package user.view.achievement
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   
   public class CtrlAchievementIco extends UISprite
   {
      
      private var ico:Icon;
      
      private var bgCon:Sprite;
      
      private var levelArrowName:Object = {
         "1":"aw",
         "2":"ag",
         "3":"ab",
         "4":"ay",
         "5":"ar",
         "6":"ap",
         "7":"ao"
      };
      
      public function CtrlAchievementIco()
      {
         super();
         this.bgCon = new Sprite();
         addChild(this.bgCon);
         this.ico = new Icon();
         addChild(this.ico);
      }
      
      public function setContent(param1:String, param2:String) : void
      {
         this.ico.setData(param1);
         if(this.bgCon.numChildren >= 1)
         {
            this.bgCon.removeChildAt(0);
         }
         if(param2 == "")
         {
            return;
         }
         this.bgCon.addChild(UIManager.getUISkin(this.levelArrowName[param2]));
      }
   }
}

