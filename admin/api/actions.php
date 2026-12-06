<?php
require_once dirname(__FILE__) . '/../lib/Auth.php';
require_once dirname(__FILE__) . '/../lib/Actions.php';
Api::boot();
Api::method('GET');
Auth::requireUser();
Api::json(array('actions' => Actions::all()));
