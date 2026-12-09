package game.modules.seeObjectInfo.otherData
{
   import game.manager.XmlManager;
   
   public class OtherManlyData
   {
      
      private var _manlyLv:int;
      
      private var _manlyRoleNumArr:Array;
      
      private var _manlyProIdArr:Array;
      
      public function OtherManlyData()
      {
         super();
      }
      
      public function manlyRoleProValue(param1:int) : int
      {
         if(this._manlyLv == 0)
         {
            return 0;
         }
         this.refreshManlyArr(this._manlyLv);
         var _loc2_:int = this._manlyProIdArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this._manlyRoleNumArr[_loc2_];
         }
         return 0;
      }
      
      public function refreshManlyArr(param1:int) : void
      {
         var proStr:String = null;
         var proArr:Array = null;
         var i:int = 0;
         var curPidArr:Array = null;
         var manlyLv:int = param1;
         this._manlyRoleNumArr = [];
         this._manlyProIdArr = [];
         proStr = XmlManager.domineerLeaderXml.children().(@id == manlyLv).attribute("add_Property");
         proArr = proStr.split(",");
         i = 0;
         while(i < proArr.length)
         {
            curPidArr = [];
            curPidArr = proArr[i].split("|");
            this._manlyProIdArr.push(int(curPidArr[0]));
            this._manlyRoleNumArr.push(int(curPidArr[1]));
            i++;
         }
      }
      
      public function set manlyLv(param1:int) : void
      {
         this._manlyLv = param1;
      }
   }
}

