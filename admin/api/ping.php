<?php
require_once dirname(__FILE__) . '/../lib/Api.php';
Api::boot();
Api::method('GET');
Api::json(array('ok' => true));
