<?php
/* ActivityMgr (lịch, chu kỳ tuần/tháng) và ActivityXml (vá xmls.txt cho client). Không ghi DB. */
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';
Rpcfw::boot();

function t_d($t)
{
    return $t ? date('Y-m-d H:i:s', $t) : '-';
}

function test_totime_formats()
{
    t_assert_eq(1796648673, ActivityMgr::toTime(1796648673), 'timestamp int');
    t_assert_eq(1796648673, ActivityMgr::toTime('1796648673'), 'timestamp chuỗi');
    // btstore lưu YmdHis dạng số nguyên 14 chữ số
    t_assert_eq('2016-02-07 10:00:00', t_d(ActivityMgr::toTime(20160207100000)), 'YmdHis int');
    t_assert_eq('2016-02-07 10:00:00', t_d(ActivityMgr::toTime('20160207100000')), 'YmdHis chuỗi');
    t_assert_eq(0, ActivityMgr::toTime(''), 'rỗng');
}

function test_weekly()
{
    $cfg = array('enabled' => true, 'start' => '20261130100000', 'end' => '', 'cycle' => 'weekly', 'duration' => 5 * 86400, 'until' => '');
    $o = ActivityMgr::occurrenceAt($cfg, strtotime('2026-12-07 12:00'));
    t_assert_eq('2026-12-07 10:00:00', t_d($o[0]), 'trong kỳ tuần 2');
    t_assert_eq('2026-12-12 10:00:00', t_d($o[1]), 'kết thúc sau 5 ngày');
    $o = ActivityMgr::occurrenceAt($cfg, strtotime('2026-12-13 12:00'));
    t_assert_eq('2026-12-14 10:00:00', t_d($o[0]), 'giữa hai kỳ -> kỳ sau');
    $o = ActivityMgr::occurrenceAt($cfg, strtotime('2026-11-01 12:00'));
    t_assert_eq('2026-11-30 10:00:00', t_d($o[0]), 'trước kỳ đầu -> kỳ đầu');
}

function test_monthly_clamp_and_until()
{
    $cfg = array('enabled' => true, 'start' => '20260131040000', 'cycle' => 'monthly', 'duration' => 3 * 86400);
    t_assert_eq('2026-02-28 04:00:00', t_d(ActivityMgr::periodStart('monthly', strtotime('2026-01-31 04:00'), 1)), 'ngày 31 -> 28/2');
    $o = ActivityMgr::occurrenceAt($cfg, strtotime('2026-03-01 12:00'));
    t_assert_eq('2026-02-28 04:00:00', t_d($o[0]), 'đang trong kỳ tháng 2');
    $o = ActivityMgr::occurrenceAt($cfg, strtotime('2026-03-05 12:00'));
    t_assert_eq('2026-03-31 04:00:00', t_d($o[0]), 'kỳ tháng 3');
    $cfg['until'] = '20260301000000';
    t_assert_eq(null, ActivityMgr::occurrenceAt($cfg, strtotime('2026-03-05 12:00')), 'until dừng lặp');
}

function test_disabled_and_none()
{
    t_assert_eq(null, ActivityMgr::occurrenceAt(array('enabled' => false, 'start' => 0), time()), 'tắt');
    $cfg = array('enabled' => true, 'start' => '20200101000000', 'end' => '20200201000000', 'cycle' => 'none');
    t_assert_eq(null, ActivityMgr::occurrenceAt($cfg, strtotime('2026-01-01')), 'đã hết hạn');
}

function test_xml_patch_rows()
{
    $xml = '<root><a id="1" beginTime="20160101000000" endTime="20160201000000" need="5"/></root>';
    $c = array('tag' => 'a', 'start' => 'beginTime', 'end' => 'endTime', 'attrs' => array('need' => 'need'));
    $occ = array(strtotime('2026-12-07 10:00:00'), strtotime('2026-12-12 10:00:00'));
    $out = ActivityXml::patchRows($xml, $c, array('need' => 9), $occ);
    t_assert_true(strpos($out, 'beginTime="20261207100000"') !== false, 'đổi thời gian bắt đầu: ' . $out);
    t_assert_true(strpos($out, 'endTime="20261212100000"') !== false, 'đổi thời gian kết thúc');
    t_assert_true(strpos($out, 'need="9"') !== false, 'đổi thuộc tính');
}

function test_xml_zip_roundtrip()
{
    $raw = file_get_contents('/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt');
    t_assert_true($raw !== false && strlen($raw) > 1000, 'đọc được xmls.txt gốc');
    $e = ActivityXml::zipEntries($raw);
    t_assert_true(isset($e['discount_activity.xml']), 'có discount_activity.xml');
    $p = array('discount_activity.xml' => '<root><x/></root>');
    $z = ActivityXml::zipReplace($raw, $e, $p);
    $e2 = ActivityXml::zipEntries($z);
    t_assert_eq(count($e), count($e2), 'số file giữ nguyên');
    t_assert_eq('<root><x/></root>', ActivityXml::zipRead($z, $e2['discount_activity.xml']), 'file đã thay');
    $other = null;
    foreach ($e as $n => $v) {
        if ($n !== 'discount_activity.xml') { $other = $n; break; }
    }
    t_assert_eq(ActivityXml::zipRead($raw, $e[$other]), ActivityXml::zipRead($z, $e2[$other]), 'file khác giữ nguyên');
}

t_run(array('test_totime_formats', 'test_weekly', 'test_monthly_clamp_and_until', 'test_disabled_and_none',
    'test_xml_patch_rows', 'test_xml_zip_roundtrip'));
