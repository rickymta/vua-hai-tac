package partnerTrialRank.mvc.proxy.data
{
   public class TrialRankVO
   {
      
      private var _uid:uint;
      
      private var _utid:uint;
      
      private var _name:String = "";
      
      private var _level:int;
      
      private var _star:int;
      
      private var _max_pass:int;
      
      private var _rank:int;
      
      public function TrialRankVO(param1:Object = null, param2:int = 0)
      {
         super();
         param1 && this.updateData(param1,param2);
      }
      
      public function updateData(param1:Object, param2:int) : void
      {
         this.uid = param1.uid;
         this.utid = param1.utid;
         this.name = param1.uname;
         this.level = param1.level;
         this.star = param1.star;
         this.max_pass = param1.maxpass;
         this.rank = param2;
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function set uid(param1:uint) : void
      {
         this._uid = param1;
      }
      
      public function get utid() : uint
      {
         return this._utid;
      }
      
      public function set utid(param1:uint) : void
      {
         this._utid = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get star() : int
      {
         return this._star;
      }
      
      public function set star(param1:int) : void
      {
         this._star = param1;
      }
      
      public function get max_pass() : int
      {
         return this._max_pass;
      }
      
      public function set max_pass(param1:int) : void
      {
         this._max_pass = param1;
      }
      
      public function get rank() : int
      {
         return this._rank;
      }
      
      public function set rank(param1:int) : void
      {
         this._rank = param1;
      }
   }
}

