package servicechallengeworship.util
{
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   
   public class WorldBossIcon extends Icon
   {
      
      private var _htid:int;
      
      public var data:Object;
      
      public var bossName:String;
      
      public var curDay:int;
      
      private var curBg:UISkin;
      
      private var formationBg:UISkin;
      
      public var show_info:Object;
      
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
      
      public function setBgVisible(param1:Boolean) : void
      {
         this.curBg.visible = !param1;
         this.formationBg.visible = param1;
      }
   }
}

