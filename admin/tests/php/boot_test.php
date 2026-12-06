<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Config.php';
require_once dirname(__FILE__) . '/../../lib/Rpcfw.php';

function test_config_reads_logic_ip()
{
    t_assert_true(preg_match('/^\d+\.\d+\.\d+\.14$/', Config::get('LOGIC')) === 1, 'LOGIC phải có dạng x.x.x.14');
}

function test_rpcfw_boot_twice()
{
    Rpcfw::boot();
    Rpcfw::boot();
    t_assert_true(true, 'boot hai lần không lỗi');
}

function test_userdao_reads_test_user()
{
    Rpcfw::boot();
    $r = UserDao::getUserFieldsByUid(20400, array('uid'));
    t_assert_eq(20400, intval($r['uid']), 'uid thử');
}

function test_serverproxy_count()
{
    Rpcfw::boot();
    $p = new ServerProxy();
    t_assert_true(is_int($p->getTotalCount()), 'getTotalCount trả số nguyên');
}

t_run(array('test_config_reads_logic_ip', 'test_rpcfw_boot_twice',
    'test_userdao_reads_test_user', 'test_serverproxy_count'));
