package GatherWord.view
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabButton;
   
   public class GatherWordTab extends TabButton
   {
      
      public function GatherWordTab(param1:String, param2:Vector.<UISkin>, param3:String = null, param4:Boolean = false)
      {
         var _loc5_:UISkin = null;
         super(param1,param2,param3);
         if(param4)
         {
            _loc5_ = UIManager.getUISkin("gatherHot");
            addChild(_loc5_);
         }
      }
   }
}

