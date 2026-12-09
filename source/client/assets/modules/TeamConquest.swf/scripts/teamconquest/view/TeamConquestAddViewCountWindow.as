package teamconquest.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import teamconquest.mediator.TeamConquestAddViewCountMediator;
   import util.Globalization;
   
   public class TeamConquestAddViewCountWindow extends PopUpWindow
   {
      
      public var originalBtn:ImgButton;
      
      public var doubleBtn:ImgButton;
      
      public var tripleBtn:ImgButton;
      
      public var fourfoldBtn:ImgButton;
      
      private var addLabelTag1:Label;
      
      private var addLabelTag2:Label;
      
      public var addInput:TextInput;
      
      private var originalLabel:Label;
      
      private var doubleLabel:Label;
      
      private var tripleLabel:Label;
      
      private var fourfoldLabel:Label;
      
      public var okBtn:Button;
      
      public var cancleBtn:Button;
      
      public var infoAlertText:Label;
      
      public var titleLabel2:Label;
      
      private var costLabelTag1:Label;
      
      public var costValueLabel:Label;
      
      private var costLabelTag2:Label;
      
      public function TeamConquestAddViewCountWindow()
      {
         var _loc1_:Sprite = null;
         var _loc2_:DisplayObject = null;
         super(350,270);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("TeamConquestIcon5"));
         addChild(_loc2_ = UIManager.getUISkin("pane_bg_light"));
         (_loc2_ as UISkin).setSize(328,200);
         _loc2_.x = 10;
         _loc2_.y = 30;
         addChild(_loc2_ = UIManager.getUISkin("line2"));
         (_loc2_ as UISkin).setSize(300,2);
         _loc2_.x = 30;
         _loc2_.y = 80;
         addChild(this.titleLabel2 = new Label(Globalization.getString("TeamConquest.15"),TextFormatLib.format_0xFFED89_14px_bold));
         this.titleLabel2.x = 100;
         this.titleLabel2.y = 50;
         addChild(this.addLabelTag1 = new Label(Globalization.getString("TeamConquest.17"),TextFormatLib.format_0xFFFFFF_12px));
         this.addLabelTag1.x = 80;
         this.addLabelTag1.y = 100;
         addChild(this.addInput = new TextInput("1",70));
         this.addInput.x = 152;
         this.addInput.y = this.addLabelTag1.y;
         this.addInput.maxChars = 9;
         addChild(this.addLabelTag2 = new Label(Globalization.getString("experienceplate.13"),TextFormatLib.format_0xFFFFFF_12px));
         this.addLabelTag2.x = 230;
         this.addLabelTag2.y = this.addLabelTag1.y;
         addChild(this.costLabelTag1 = new Label(Globalization.getString("TeamConquest.18"),TextFormatLib.format_0xFFFFFF_12px));
         this.costLabelTag1.x = 80;
         this.costLabelTag1.y = 130;
         addChild(_loc2_ = UIManager.getUISkin("pane_normal"));
         (_loc2_ as UISkin).setSize(70,20);
         _loc2_.x = 152;
         _loc2_.y = this.costLabelTag1.y;
         addChild(this.costValueLabel = new Label("1",TextFormatLib.format_verdana_0xFFF600_12px));
         this.costValueLabel.x = 152;
         this.costValueLabel.y = this.costLabelTag1.y;
         addChild(this.costLabelTag2 = new Label(Globalization.getString("TeamConquest.19"),TextFormatLib.format_verdana_0xFFF600_12px));
         this.costLabelTag2.x = 230;
         this.costLabelTag2.y = this.costLabelTag1.y;
         addChild(this.okBtn = new Button(Globalization.getString("Globalization.37"),TextFormatLib.format_0xFFED89_12px,80));
         this.okBtn.x = 75;
         this.okBtn.y = 165;
         addChild(this.cancleBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xFFED89_12px,80));
         this.cancleBtn.x = 195;
         this.cancleBtn.y = this.okBtn.y;
         AppFacade.instance.registerMediator(new TeamConquestAddViewCountMediator(TeamConquestAddViewCountMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamConquestAddViewCountMediator.NAME);
         super.dispose();
      }
   }
}

