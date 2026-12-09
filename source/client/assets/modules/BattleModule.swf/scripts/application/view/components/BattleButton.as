package application.view.components
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.button.Button;
   
   public class BattleButton extends Button
   {
      
      public function BattleButton(param1:String = "", param2:int = 120)
      {
         var _loc3_:TextFormat = new TextFormat("宋体",12,16775474);
         super(param1,_loc3_,param2,UIManager.getMultiUISkin("button_big"));
      }
   }
}

