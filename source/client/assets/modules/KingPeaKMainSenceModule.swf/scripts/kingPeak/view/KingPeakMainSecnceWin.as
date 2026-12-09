package kingPeak.view
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import kingPeak.mediator.KingPeakMediator;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class KingPeakMainSecnceWin extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var backBtn:ImgButton;
      
      public var helpBtn:ImgButton;
      
      public var bagBtn:ImgButton;
      
      public var eastFightBtn:ImgButton;
      
      public var westFightBtn:ImgButton;
      
      public var northFightBtn:ImgButton;
      
      public var southFightBtn:ImgButton;
      
      public var finalFightBtn:ImgButton;
      
      private var myCampLb:Label;
      
      private var todayCheerNum:Label;
      
      private var buttonContainer:UISprite;
      
      private var snowAndFireMCBg:MovieClip;
      
      private var jumpUserMC:MovieClip;
      
      public function KingPeakMainSecnceWin()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("mainPeakKingBg");
         addChild(_loc1_);
         this.snowAndFireMCBg = AssetManager.getMc("snowAndFireMC");
         this.snowAndFireMCBg.x = 712;
         this.snowAndFireMCBg.y = 363;
         this.initUI();
         addChild(this.snowAndFireMCBg);
         this.snowAndFireMCBg.mouseChildren = false;
         this.snowAndFireMCBg.mouseEnabled = false;
         AppFacade.instance.registerMediator(new KingPeakMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc4_:UISkin = null;
         var _loc12_:String = null;
         var _loc15_:Array = null;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:UISkin = null;
         var _loc19_:int = 0;
         var _loc20_:String = null;
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:UISkin = UIManager.getUISkin("peakMainDiTxt");
         var _loc3_:UISkin = UIManager.getUISkin("peakMainjieTxt");
         if(_loc1_ < 10)
         {
            _loc4_ = UIManager.getUISkin("peakMainNum" + _loc1_);
            _loc2_.x = 520;
            _loc4_.x = _loc2_.x + 45;
            _loc3_.x = _loc2_.x + 87;
            _loc2_.y = _loc3_.y = 23;
            _loc4_.y = 25;
         }
         else if(_loc1_ >= 10 && _loc1_ <= 99)
         {
            _loc15_ = String(_loc1_).split("");
            _loc16_ = int(_loc15_[0]);
            _loc17_ = int(_loc15_[1]);
            _loc4_ = UIManager.getUISkin("peakMainNum" + _loc16_);
            _loc18_ = UIManager.getUISkin("peakMainNum" + _loc17_);
            _loc2_.x = 520;
            _loc4_.x = _loc2_.x + 45;
            _loc18_.x = _loc2_.x + 80;
            _loc3_.x = _loc2_.x + 116;
            _loc2_.y = _loc3_.y = 23;
            _loc4_.y = _loc18_.y = 25;
            addChild(_loc18_);
         }
         addChild(_loc2_);
         addChild(_loc4_);
         addChild(_loc3_);
         var _loc5_:UISkin = UIManager.getUISkin("normalFightTxt");
         this.eastFightBtn = new ImgButton(UIManager.getMultiUISkin("peakEastBtn"));
         this.eastFightBtn.x = 296;
         this.eastFightBtn.y = 68;
         addChild(this.eastFightBtn);
         var _loc6_:UISkin = UIManager.getUISkin("northFightTxt");
         _loc6_.x = 390;
         _loc6_.y = 240;
         addChild(_loc6_);
         _loc5_.x = _loc6_.x + 32;
         _loc5_.y = _loc6_.y;
         addChild(_loc5_);
         this.westFightBtn = new ImgButton(UIManager.getMultiUISkin("peakWestBtn"));
         this.westFightBtn.x = 281;
         this.westFightBtn.y = 331;
         addChild(this.westFightBtn);
         var _loc7_:UISkin = UIManager.getUISkin("westFightTxt");
         _loc7_.x = 373;
         _loc7_.y = 485;
         addChild(_loc7_);
         _loc5_ = UIManager.getUISkin("normalFightTxt");
         _loc5_.x = _loc7_.x + 32;
         _loc5_.y = _loc7_.y;
         addChild(_loc5_);
         this.southFightBtn = new ImgButton(UIManager.getMultiUISkin("peakSouthBtn"));
         this.southFightBtn.x = 877;
         this.southFightBtn.y = 31;
         addChild(this.southFightBtn);
         var _loc8_:UISkin = UIManager.getUISkin("eastFightTxt");
         _loc8_.x = 1019;
         _loc8_.y = 202;
         addChild(_loc8_);
         _loc5_ = UIManager.getUISkin("normalFightTxt");
         _loc5_.x = _loc8_.x + 32;
         _loc5_.y = _loc8_.y;
         addChild(_loc5_);
         this.northFightBtn = new ImgButton(UIManager.getMultiUISkin("peakNorthBtn"));
         this.northFightBtn.x = 887;
         this.northFightBtn.y = 353;
         addChild(this.northFightBtn);
         var _loc9_:UISkin = UIManager.getUISkin("southFightTxt");
         _loc9_.x = 1016;
         _loc9_.y = 518;
         addChild(_loc9_);
         _loc5_ = UIManager.getUISkin("normalFightTxt");
         _loc5_.x = _loc9_.x + 32;
         _loc5_.y = _loc9_.y;
         addChild(_loc5_);
         this.finalFightBtn = new ImgButton(UIManager.getMultiUISkin("peakFinalBtn"));
         this.finalFightBtn.x = 588;
         this.finalFightBtn.y = 207;
         addChild(this.finalFightBtn);
         var _loc10_:UISkin = UIManager.getUISkin("finalFightTxt");
         _loc10_.x = 684;
         _loc10_.y = 183;
         addChild(_loc10_);
         var _loc11_:int = int(MainData.getInstance().peakFightData.divisionId);
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         if(_loc11_ != 0)
         {
            if(_loc11_ == 1)
            {
               _loc12_ = Globalization.getString("peakKingFight.31");
               _loc13_ = 465;
               _loc14_ = 210;
            }
            else if(_loc11_ == 2)
            {
               _loc12_ = Globalization.getString("peakKingFight.34");
               _loc13_ = 432;
               _loc14_ = 440;
            }
            else if(_loc11_ == 3)
            {
               _loc12_ = Globalization.getString("peakKingFight.32");
               _loc13_ = 1053;
               _loc14_ = 202;
            }
            else if(_loc11_ == 4)
            {
               _loc12_ = Globalization.getString("peakKingFight.33");
               _loc13_ = 1067;
               _loc14_ = 450;
            }
            else if(_loc11_ == 5)
            {
               _loc12_ = Globalization.getString("peakKingFight.30");
               _loc13_ = 750 - 90;
               _loc14_ = 350 - 75;
            }
         }
         if(_loc11_ != 0)
         {
            _loc19_ = int(MainData.getInstance().userData.utid);
            _loc20_ = "CruiseHeroHeader" + _loc19_;
            this.jumpUserMC = AssetManager.getMc(_loc20_);
            this.jumpUserMC.x = _loc13_;
            this.jumpUserMC.y = _loc14_;
            addChild(this.jumpUserMC);
            this.jumpUserMC.stop();
            this.jumpUserMC["worldHeroShow"].stop;
            this.jumpUserMC["worldHeroShow"].visible = false;
            this.jumpUserMC["worldHeroHide"].stop();
            this.jumpUserMC["worldHeroHide"].visible = false;
            MovieClip(this.jumpUserMC["worldHeroPos"]).gotoAndPlay(1);
            this.jumpUserMC["worldHeroPos"].visible = true;
         }
         this.myCampLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.myCampLb.text = Globalization.getString("peakKingFight.29") + _loc12_;
         this.myCampLb.x = 674;
         this.myCampLb.y = 523 + 70;
         addChild(this.myCampLb);
         if(_loc11_ == 0)
         {
            this.myCampLb.visible = false;
         }
         this.todayCheerNum = new Label("",TextFormatLib.format_0xffed89_12px);
         this.todayCheerNum.x = this.myCampLb.x;
         this.todayCheerNum.y = 543 + 70;
         addChild(this.todayCheerNum);
         if(_loc11_ != 0)
         {
            this.todayCheerNum.text = Globalization.getString("peakKingFight.27");
         }
         else
         {
            this.todayCheerNum.text = Globalization.getString("peakKingFight.28") + MainData.getInstance().peakFightData.restCheerNum;
         }
         this.buttonContainer = new UISprite();
         this.buttonContainer.y = 4;
         addChild(this.buttonContainer);
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("hallOfFameBtn"));
         this.buttonContainer.addChild(this.bagBtn);
         this.backBtn = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         this.backBtn.x = this.bagBtn.x + 95;
         this.backBtn.y = this.bagBtn.y + 7;
         this.buttonContainer.addChild(this.backBtn);
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler(param1);
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(KingPeakMediator.NAME);
         super.dispose();
      }
      
      public function stageResize() : void
      {
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
      }
   }
}

