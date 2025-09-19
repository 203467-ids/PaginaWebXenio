<?php
/*Clase de conexión a la base de datos*/
class DB{
	public $query = NULL;
	private $sqlResult = NULL;

	private $conn_id = false;

	private $sqlHost;
	private $sqlDatabase;
	private $sqlUser;
	private $sqlPassword;

	private $conn_error = NULL;
	private $conn_errno = NULL;

	public function setSqlHost($value)
	{
		$this->sqlHost = $value;
	}
	public function getSqlHost()
	{
		return $this->sqlHost;
	}
	public function setSqlDatabase($value)
	{
		$this->sqlDatabase = $value;
	}
	public function getSqlDatabase()
	{
		return $this->sqlDatabase;
	}
	public function setSqlUser($value)
	{
		$this->sqlUser = $value;
	}
	public function getSqlUser()
	{
		return $this->sqlUser;
	}
	public function setSqlPassword($value)
	{
		$this->sqlPassword = $value;
	}
	public function getSqlPassword()
	{
		return $this->sqlPassword;
	}
	public function setQuery($value)
	{
		$this->query = $value;
	}
	public function getQuery()
	{
		return $this->query;
	}
	public function getErrno()
	{
		return $this->conn_errno;
	}
	public function getError()
	{
		return $this->conn_error;
	}

	function __construct()
	{
		$this->sqlHost = SQL_HOST;
		$this->sqlDatabase = SQL_DATABASE;
		$this->sqlUser = SQL_USER;
		$this->sqlPassword = SQL_PASSWORD;
	}

	function CleanQuery(){
		mysqli_free_result($this->sqlResult);
		unset($this->sqlResult);
		unset($this->query);
	}

	public function CloseConect(){
		mysql_close($this->conn_id);
		unset($this->conn_id);
	}

	public function DatabaseConnect(){
		$this->conn_id = mysql_connect($this->sqlHost, $this->sqlUser, $this->sqlPassword, 1);
		if (!$this->conn_id) {
		    $this->conn_errno = mysql_errno();
		    $this->conn_error = mysql_error();
		}else{
			$db_select = mysql_select_db($this->sqlDatabase, $this->conn_id);
			if (!$db_select){
				$this->conn_errno = mysql_errno();
		    	$this->conn_error = mysql_error();
			} 
		}
	}

	public function ExecuteQuery(){

		if(!$this->conn_id) $this->DatabaseConnect();
		if(!$this->conn_errno){
			mysql_query("SET NAMES 'utf8'");
			$this->sqlResult = mysql_query($this->query, $this->conn_id);
			if (!$this->sqlResult){
			    $this->conn_errno = mysql_errno();
		    	$this->conn_error = mysql_error();
			}
		}
	}

	function getResult(){

		$retArray = array();
		$this->ExecuteQuery();
		while($rs=mysql_fetch_assoc($this->sqlResult)){
			$retArray[] = $rs;
		}
		$this->CleanQuery();
		$this->CloseConect();

		return $retArray;
	}

	function getResultPosition(){

		$retArray = array();
		$this->ExecuteQuery();
		while($rs=mysql_fetch_row($this->sqlResult)){
			$retArray[] = $rs;
		}
		$this->CleanQuery();
		$this->CloseConect();

		return $retArray;
	}

	function getRow(){

		$this->ExecuteQuery();
		$rs=mysql_fetch_assoc($this->sqlResult);
		$this->CleanQuery();
		$this->CloseConect();
		return $rs;
	}

	function getSingle(){

		$this->ExecuteQuery();
		$rs=mysql_result($this->sqlResult, 0);
		if(!$rs)
			$rs = 0;
		$this->CleanQuery();
		$this->CloseConect();

		return $rs;
	}

	function getInsert(){
		$this->ExecuteQuery();
		$rs=mysql_fetch_assoc($this->sqlResult);
		$rs['REGRESOID'] = mysql_insert_id();
		$this->CleanQuery();
		$this->CloseConect();
		return $rs;
	}

}
?>