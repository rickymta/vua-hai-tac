package warena.MVC.view.component.challenge
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class LuckPostionIcon extends UISprite
   {
      
      public function LuckPostionIcon()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("gameArenaLuckIcon");
         if(_loc1_)
         {
            this.addChild(_loc1_);
            this.setToolTip(Globalization.getString("arena.17"));
         }
      }
   }
}

