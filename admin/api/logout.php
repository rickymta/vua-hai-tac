<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
Api::boot();
Api::method('POST');
Auth::requireUser();
Csrf::requireToken();
Auth::logout();
Api::json(array('ok' => true));
