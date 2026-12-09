package talks.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class CtrlPartner extends UISprite
   {
      
      public var ico:Icon;
      
      public var id:int;
      
      public var talkHideHead:UISkin;
      
      public var selected_general:UISkin;
      
      private var qualityBgCon:Sprite;
      
      private var numToQualityStrObj:Object = {
         1:"partnerWhite",
         2:"partnerGreen",
         3:"partnerBlue",
         4:"partnerYellow",
         5:"partnerRed",
         6:"partnerPurple"
      };
      
      public function CtrlPartner()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("icon_bg");
         _loc1_.width = 74;
         _loc1_.height = 74;
         addChild(_loc1_);
         this.qualityBgCon = new Sprite();
         this.qualityBgCon.x = this.qualityBgCon.y = 2;
         addChild(this.qualityBgCon);
         this.ico = new Icon();
         this.ico.buttonMode = true;
         this.ico.useHandCursor = true;
         this.ico.x = this.ico.y = 2;
         this.ico.setToolTip(Globalization.getString("talks.28"));
         addChild(this.ico);
         this.talkHideHead = UIManager.getUISkin("talkHideHead");
         this.talkHideHead.x = this.talkHideHead.y = 2;
         addChild(this.talkHideHead);
         this.selected_general = UIManager.getUISkin("selected_general");
         this.selected_general.width = 84;
         this.selected_general.height = 84;
         this.selected_general.x = this.selected_general.y = -5;
         this.selected_general.visible = false;
         addChild(this.selected_general);
      }
      
      public function setQualityBg(param1:int) : void
      {
         if(this.qualityBgCon.numChildren >= 1)
         {
            this.qualityBgCon.removeChildAt(0);
         }
         if(param1 == 0)
         {
            return;
         }
         this.qualityBgCon.addChild(UIManager.getUISkin(this.numToQualityStrObj[param1]));
      }
   }
}

