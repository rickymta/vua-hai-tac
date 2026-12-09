<?php
/**
 * xmls.txt của client, sửa theo lịch hoạt động (ActivityXml). nginx vht-web chuyển
 * /T9NuoYa/assets/xmls/xmls.txt tới đây (fastcgi, pool game trong vht-logic).
 *
 * Bản gốc lấy từ vht-web qua HTTP (fastcgi_param XMLS_BASE, chỉ cho vht-logic đọc), để các session / công cụ
 * vẫn cập nhật xmls.txt trên vht-web như trước. Kết quả được lưu trong /tmp/activity_xmls theo
 * (ETag bản gốc + nội dung đã sửa). Có lỗi gì thì trả nguyên bản gốc.
 */
define('XMLS_LOCAL', '/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt');
define('XMLS_CACHE', '/tmp/activity_xmls');

function xmls_send($body, $etag)
{
	header('Content-Type: text/plain');
	header('Cache-Control: no-cache');
	header('ETag: "' . $etag . '"');
	if (isset($_SERVER['HTTP_IF_NONE_MATCH']) && trim($_SERVER['HTTP_IF_NONE_MATCH'], '" ') === $etag)
	{
		header('HTTP/1.1 304 Not Modified');
		exit;
	}
	header('Content-Length: ' . strlen($body));
	echo $body;
	exit;
}

/** Bản gốc: array(nội dung, etag). */
function xmls_base()
{
	@mkdir(XMLS_CACHE, 0755, true);
	$url = isset($_SERVER['XMLS_BASE']) ? $_SERVER['XMLS_BASE'] : '';
	$file = XMLS_CACHE . '/base.txt';
	$meta = XMLS_CACHE . '/base.etag';
	if ($url !== '' && function_exists('curl_init'))
	{
		$old = is_file($file) && is_file($meta) ? trim(file_get_contents($meta)) : '';
		$ch = curl_init($url);
		$etag = '';
		curl_setopt_array($ch, array(CURLOPT_RETURNTRANSFER => true, CURLOPT_TIMEOUT => 10,
			// nginx 0.8 không gửi ETag: dùng Last-Modified / If-Modified-Since
			CURLOPT_HTTPHEADER => $old !== '' ? array('If-Modified-Since: ' . $old) : array(),
			CURLOPT_HEADERFUNCTION => function ($ch, $h) use (&$etag)
			{
				if (stripos($h, 'Last-Modified:') === 0)
				{
					$etag = trim(substr($h, 14));
				}
				return strlen($h);
			}));
		$body = curl_exec($ch);
		$code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
		curl_close($ch);
		if ($code == 304 && $old !== '')
		{
			$body = file_get_contents($file);
			return array($body, md5($old . strlen($body)));
		}
		if ($code == 200 && $body !== false && strlen($body) > 0)
		{
			$tmp = $file . '.' . getmypid();
			file_put_contents($tmp, $body);
			rename($tmp, $file);
			file_put_contents($meta, $etag);
			return array($body, md5($etag !== '' ? $etag . strlen($body) : md5($body)));
		}
	}
	$body = file_get_contents(XMLS_LOCAL);
	return array($body, md5($body));
}

function xmls_boot()
{
	define('ROOT', '/home/pirate/rpcfw');
	define('LIB_ROOT', ROOT . '/lib');
	define('EXLIB_ROOT', ROOT . '/exlib');
	define('DEF_ROOT', ROOT . '/def');
	define('CONF_ROOT', ROOT . '/conf');
	define('LOG_ROOT', ROOT . '/log');
	define('MOD_ROOT', ROOT . '/module');
	define('HOOK_ROOT', ROOT . '/hook');
	define('COV_ROOT', ROOT . '/cov');
	require_once DEF_ROOT . '/Define.def.php';
	if (!function_exists('btstore_get'))
	{
		require_once LIB_ROOT . '/SimpleBtstore.php';
	}
	require_once DEF_ROOT . '/Classes.def.php';
	spl_autoload_register(function ($className)
	{
		$key = strtolower($className);
		if (isset(ClassDef::$ARR_CLASS[$key]))
		{
			require_once ROOT . '/' . ClassDef::$ARR_CLASS[$key];
		}
	});
	$env = @parse_ini_file('/etc/vht-split.env');
	RPCContext::getInstance()->getFramework()->initExtern('game20002', $env['DB'], Util::genLogId(), 'pirate20002',
		time(), 0);
}

list($base, $baseTag) = xmls_base();
try
{
	xmls_boot();
	$entries = ActivityXml::zipEntries($base);
	$read = function ($name) use ($base, $entries)
	{
		return isset($entries[$name]) ? ActivityXml::zipRead($base, $entries[$name]) : null;
	};
	$repl = ActivityXml::patches($read);
	foreach (array_keys($repl) as $name)
	{
		if (!isset($entries[$name]))
		{
			unset($repl[$name]);
		}
	}
	if (empty($repl))
	{
		xmls_send($base, $baseTag);
	}
	ksort($repl);
	$key = md5($baseTag . serialize($repl));
	$out = XMLS_CACHE . '/' . $key . '.txt';
	if (!is_file($out))
	{
		$tmp = $out . '.' . getmypid();
		file_put_contents($tmp, ActivityXml::zipReplace($base, $entries, $repl));
		rename($tmp, $out);
		// dọn bản cũ (giữ 20 bản mới nhất)
		$old = glob(XMLS_CACHE . '/*.txt');
		usort($old, function ($a, $b)
		{
			return filemtime($b) - filemtime($a);
		});
		foreach (array_slice($old, 21) as $f)
		{
			if (basename($f) != 'base.txt')
			{
				@unlink($f);
			}
		}
	}
	xmls_send(file_get_contents($out), $key);
}
catch (Exception $e)
{
	if (class_exists('Logger', false))
	{
		Logger::warning('activity_xmls: %s', $e->getMessage());
	}
	xmls_send($base, $baseTag);
}
