<?php
require_once dirname(__FILE__) . '/TestLib.php';
require_once dirname(__FILE__) . '/../../lib/Session.php';

function test_session_ids_random()
{
    $seen = array();
    for ($i = 0; $i < 20; $i++) {
        $id = Session::newId();
        t_assert_true((bool)preg_match('/^[0-9a-f]{64}$/', $id), 'id gồm 64 ký tự hex: ' . $id);
        t_assert_true(!isset($seen[$id]), 'id không được trùng');
        $seen[$id] = true;
    }
}

function test_session_entropy_ini()
{
    // dự phòng: ini của PHP cũng phải đủ entropy nếu PHP tự sinh id ở đâu đó
    Session::configure();
    t_assert_true(intval(ini_get('session.entropy_length')) >= 32, 'entropy_length >= 32');
    t_assert_eq('/dev/urandom', ini_get('session.entropy_file'), 'entropy_file');
}

t_run(array('test_session_ids_random', 'test_session_entropy_ini'));
