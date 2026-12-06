<?php
$GLOBALS['t_failed'] = false;

function t_assert_eq($expected, $actual, $msg)
{
    if ($expected !== $actual) {
        throw new Exception($msg . ' (mong đợi ' . var_export($expected, true)
            . ', nhận ' . var_export($actual, true) . ')');
    }
}

function t_assert_true($cond, $msg)
{
    if (!$cond) {
        throw new Exception($msg);
    }
}

// Chạy $body rồi luôn chạy $cleanup (kể cả khi assert hỏng).
function t_finally($body, $cleanup)
{
    try {
        call_user_func($body);
    } finally {
        call_user_func($cleanup);
    }
}

function t_run(array $tests)
{
    $failed = 0;
    foreach ($tests as $name) {
        try {
            call_user_func($name);
            echo "PASS $name\n";
        } catch (Exception $e) {
            echo "FAIL $name: " . $e->getMessage() . "\n";
            $failed++;
        }
    }
    exit($failed > 0 ? 1 : 0);
}
