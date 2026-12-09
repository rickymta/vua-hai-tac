package astrolabe.view
{
   import astrolabe.compent.TrivialItem;
   import astrolabe.mediator.AstrolabeAttributeMediator;
   import astrolabe.mediator.AstrolabeMediator;
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.mainUI.component.SpecialImgButton;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AstrolabeModule extends PopUpWindow
   {
      
      public var plate:AstrolabePlate;
      
      public var attribute:AstrolabeAttribute;
      
      public var takeExpButton:SpecialImgButton;
      
      public var buyButton:SpecialImgButton;
      
      public var mountBtn:SpecialImgButton;
      
      public var demountBtn:SpecialImgButton;
      
      public var mainLevelTitle:UISkin;
      
      public var toneNumUic:TrivialItem;
      
      public var jieUic:Label;
      
      public var levelUic:Label;
      
      public var startBg:MovieClip;
      
      public var mountLabel:Label;
      
      private var testBg:UISkin;
      
      public var resetBtn:Button;
      
      public var takeExpButtonBg:MovieClip;
      
      public function AstrolabeModule()
      {
         super(762,572);
         this.setTitleImageData(UIManager.getUISkin("AstrolabeText2").bitmapData);
         this.isLive = false;
         this.startBg = AssetManager.getMc("AstrolabeStarsBg");
         this.startBg.x = 260;
         this.startBg.y = 288;
         this.addChild(this.startBg);
         this.plate = new AstrolabePlate();
         this.plate.x = 51;
         this.plate.y = 56;
         addChild(this.plate);
         this.attribute = addChild(new AstrolabeAttribute()) as AstrolabeAttribute;
         this.attribute.x = 526;
         this.attribute.y = 27;
         this.takeExpButton = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeGet"),0,0,true);
         this.takeExpButton.setToolTip(Globalization.getString("ui.31"));
         this.takeExpButton.x = 20;
         this.takeExpButton.y = 490;
         addChild(this.takeExpButton);
         addChild(this.takeExpButtonBg = AssetManager.getMc("AstrolabeTakeBg"));
         this.takeExpButtonBg.x = this.takeExpButton.x + 75;
         this.takeExpButtonBg.y = this.takeExpButton.y + 24;
         this.takeExpButtonBg.visible = this.takeExpButtonBg.mouseChildren = this.takeExpButtonBg.mouseEnabled = false;
         this.buyButton = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeBuy"),0,0,true);
         this.buyButton.setToolTip(Globalization.getString("ui.31"));
         this.buyButton.x = 360;
         this.buyButton.y = 490;
         addChild(this.buyButton);
         this.mountBtn = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeMount"),0,0,true);
         this.demountBtn = new SpecialImgButton(UIManager.getMultiUISkin("AstrolabeDeMount"),0,0,true);
         this.mountBtn.x = this.demountBtn.x = 215;
         this.mountBtn.y = this.demountBtn.y = 500;
         addChild(this.mountBtn);
         addChild(this.demountBtn);
         this.mountBtn.visible = this.demountBtn.visible = false;
         this.mainLevelTitle = UIManager.getUISkin("AstrolabeText1");
         this.mainLevelTitle.x = 350;
         this.mainLevelTitle.y = 40;
         addChild(this.mainLevelTitle);
         this.resetBtn = addChild(new Button(Globalization.getString("Astrolabe.label.reset"),null,80)) as Button;
         this.resetBtn.x = 410;
         this.resetBtn.y = 420;
         this.resetBtn.visible = false;
         this.jieUic = new Label("",TextFormatLib.format_0xE0FFFE_12px);
         this.jieUic.text = "";
         this.jieUic.x = 380;
         this.jieUic.y = 70;
         addChild(this.jieUic);
         this.levelUic = new Label("",TextFormatLib.format_0xE0FFFE_12px);
         this.levelUic.text = "";
         this.levelUic.x = 440;
         this.levelUic.y = 70;
         addChild(this.levelUic);
         this.toneNumUic = new TrivialItem(130);
         this.toneNumUic.title = Globalization.getString("Astrolabe.button.stoneName");
         this.toneNumUic.content = "200";
         this.toneNumUic.x = 370;
         this.toneNumUic.y = 460;
         addChild(this.toneNumUic);
         this.mountLabel = new Label("",TextFormatLib.format_0xE0FFFE_12px);
         this.mountLabel.x = 25;
         this.mountLabel.y = 450;
         this.regPureMVC();
      }
      
      override public function show(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ASTROLABE_SHOW);
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new AstrolabeMediator(AstrolabeMediator.NAME,this));
         _loc1_.registerMediator(new AstrolabeAttributeMediator(AstrolabeAttributeMediator.NAME,this.attribute));
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeMediator(AstrolabeMediator.NAME);
         _loc1_.removeMediator(AstrolabeAttributeMediator.NAME);
      }
      
      override public function dispose() : void
      {
         this.takeExpButtonBg && this.takeExpButtonBg.stop();
         this.takeExpButtonBg.parent && this.takeExpButtonBg.parent.removeChild(this.takeExpButtonBg);
         this.takeExpButtonBg = null;
         this.removePureMVC();
         super.dispose();
      }
   }
}

