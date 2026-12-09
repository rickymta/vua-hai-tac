package expeditionWord.view
{
   import mmo.ui.container.Icon;
   
   public class WorldBossIcon extends Icon
   {
      
      private var _htid:int;
      
      public var data:Object;
      
      public var bossName:String;
      
      public function WorldBossIcon()
      {
         super();
      }
      
      public function get htid() : int
      {
         return this._htid;
      }
      
      public function set htid(param1:int) : void
      {
         this._htid = param1;
      }
   }
}

