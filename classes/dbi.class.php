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
		mysqli_close($this->conn_id);
		unset($this->conn_id);
	}

	public function DatabaseConnect(){
		$this->conn_id = mysqli_connect($this->sqlHost, $this->sqlUser, $this->sqlPassword, $this->sqlDatabase);
		if (!$this->conn_id) {
		    $this->conn_errno = mysqli_connect_errno();
		    $this->conn_error = mysqli_connect_error();
		}
	}

	public function ExecuteQuery(){

		if(!$this->conn_id) $this->DatabaseConnect();
		if(!$this->conn_errno){
			mysqli_set_charset($this->conn_id,"utf8");
			$this->sqlResult = mysqli_query($this->conn_id,$this->query);
			if (!$this->sqlResult){
			    $this->conn_errno = mysqli_connect_errno();
		    	$this->conn_error = mysqli_connect_error();
			}
		}
	}

	function getResult(){

		$retArray = array();
		$this->ExecuteQuery();
		while($rs=mysqli_fetch_assoc($this->sqlResult)){
			$retArray[] = $rs;
		}
		$this->CleanQuery();
		$this->CloseConect();

		return $retArray;
	}

	function getResultPosition(){

		$retArray = array();
		$this->ExecuteQuery();
		while($rs=mysqli_fetch_row($this->sqlResult)){
			$retArray[] = $rs;
		}
		$this->CleanQuery();
		$this->CloseConect();

		return $retArray;
	}

	function getRow(){

		$this->ExecuteQuery();
		$rs=mysqli_fetch_assoc($this->sqlResult);
		$this->CleanQuery();
		$this->CloseConect();
		return $rs;
	}

	function getSingle(){

		$this->ExecuteQuery();
		mysqli_data_seek($this->sqlResult,0);
		$rs=mysqli_fetch_row($this->sqlResult);
		$rs=$rs[0];
		if(!$rs)
			$rs = 0;
		$this->CleanQuery();
		$this->CloseConect();

		return $rs;
	}

	function getInsert(){
		$this->ExecuteQuery();
		$rs=mysqli_fetch_assoc($this->sqlResult);
		$rs['REGRESOID'] = mysqli_insert_id($this->conn_id);
		$this->CleanQuery();
		$this->CloseConect();
		return $rs;
	}

}
?>