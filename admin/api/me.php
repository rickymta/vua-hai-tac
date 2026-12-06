<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
Api::boot();
Api::method('GET');
$u = Auth::requireUser();
Api::json(array('user' => $u, 'csrf' => Csrf::token()));
