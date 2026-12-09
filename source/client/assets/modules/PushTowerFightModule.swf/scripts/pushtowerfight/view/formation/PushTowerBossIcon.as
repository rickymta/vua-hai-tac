package pushtowerfight.view.formation
{
   import mmo.ui.container.Icon;
   
   public class PushTowerBossIcon extends Icon
   {
      
      private var _htid:int;
      
      public function PushTowerBossIcon()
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

