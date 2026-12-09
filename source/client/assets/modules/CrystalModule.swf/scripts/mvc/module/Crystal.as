package mvc.module
{
   public class Crystal
   {
      
      private var _crystal_id:int;
      
      private var _crystal_lv:int;
      
      private var _crystal_satus:int;
      
      private var _last_crystal_times:int;
      
      public function Crystal()
      {
         super();
      }
      
      public function get last_crystal_times() : int
      {
         return this._last_crystal_times;
      }
      
      public function set last_crystal_times(param1:int) : void
      {
         this._last_crystal_times = param1;
      }
      
      public function get crystal_satus() : int
      {
         return this._crystal_satus;
      }
      
      public function set crystal_satus(param1:int) : void
      {
         this._crystal_satus = param1;
      }
      
      public function get crystal_lv() : int
      {
         return this._crystal_lv;
      }
      
      public function set crystal_lv(param1:int) : void
      {
         this._crystal_lv = param1;
      }
      
      public function get crystal_id() : int
      {
         return this._crystal_id;
      }
      
      public function set crystal_id(param1:int) : void
      {
         this._crystal_id = param1;
      }
   }
}

