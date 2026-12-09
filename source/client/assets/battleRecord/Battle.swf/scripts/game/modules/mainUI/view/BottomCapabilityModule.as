package game.modules.mainUI.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import flash.utils.Dictionary;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.behavior.effects.GlowBehavior;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class BottomCapabilityModule extends UISprite implements IModulePart
   {
      
      public var battleTestBtn:Button;
      
      public var btnHideAll:Button;
      
      private var menuBox:UISprite;
      
      public var onHookBtn:ImgButton;
      
      public var personBtn:ImgButton;
      
      public var partnerBtn:ImgButton;
      
      public var bagBtn:ImgButton;
      
      public var socialBtn:ImgButton;
      
      public var taskBtn:ImgButton;
      
      public var strengthenBtn:ImgButton;
      
      public var studyBtn:ImgButton;
      
      public var stoneBtn:ImgButton;
      
      public var formationBtn:ImgButton;
      
      public var teamBtn:ImgButton;
      
      public var petBtn:ImgButton;
      
      public var childSp:Sprite;
      
      public var friendBtn:ImgButton;
      
      public var rankBtn:ImgButton;
      
      public var guildBtn:ImgButton;
      
      public var astrolabeBtn:ImgButton;
      
      public var spiritBtn:ImgButton;
      
      public var expBar:ExpBar;
      
      public var petTitle:UISkin;
      
      public var spiritAwardTitle:UISkin;
      
      private var buttons:Array;
      
      public var showHandler:Function;
      
      public var hideHandler:Function;
      
      public var unReadMailLbl:Label;
      
      public var bgSkin:UISkin;
      
      private var fullMC:MovieClip;
      
      private var isHide:Boolean = false;
      
      private var _menuShowOver:Function;
      
      public function BottomCapabilityModule()
      {
         super();
         this.expBar = new ExpBar();
         this.expBar.y = -this.expBar.height - 2;
         this.expBar.x = -this.expBar.width;
         addChild(this.expBar);
         this.menuBox = new UISprite();
         var _loc1_:Number = 0;
         this.personBtn = new ImgButton(UIManager.getMultiUISkin("user"));
         this.personBtn.setToolTip(Globalization.getString("button.1"),UISprite.RIGHT_MIDDLE);
         this.partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner"));
         this.partnerBtn.setToolTip(Globalization.getString("button.2"),UISprite.RIGHT_MIDDLE);
         this.bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this.bagBtn.setToolTip(Globalization.getString("button.3"),UISprite.RIGHT_MIDDLE);
         this.strengthenBtn = new ImgButton(UIManager.getMultiUISkin("strengthen"));
         this.strengthenBtn.setToolTip(Globalization.getString("button.5"),UISprite.RIGHT_MIDDLE);
         this.studyBtn = new ImgButton(UIManager.getMultiUISkin("study"));
         this.studyBtn.setToolTip(Globalization.getString("button.6"),UISprite.RIGHT_MIDDLE);
         this.socialBtn = new ImgButton(UIManager.getMultiUISkin("social"));
         this.socialBtn.setToolTip(Globalization.getString("button.8"),UISprite.RIGHT_MIDDLE);
         this.formationBtn = new ImgButton(UIManager.getMultiUISkin("formation"));
         this.formationBtn.setToolTip(Globalization.getString("button.4"),UISprite.RIGHT_MIDDLE);
         this.teamBtn = new ImgButton(UIManager.getMultiUISkin("team"));
         this.teamBtn.setToolTip(Globalization.getString("button.10"),UISprite.RIGHT_MIDDLE);
         this.stoneBtn = new ImgButton(UIManager.getMultiUISkin("mainGem"));
         this.stoneBtn.setToolTip(Globalization.getString("button.11"),UISprite.RIGHT_MIDDLE);
         this.spiritBtn = new ImgButton(UIManager.getMultiUISkin("spiritModuleBtn"));
         this.spiritBtn.setToolTip(Globalization.getString("spirit.1"),UISprite.RIGHT_MIDDLE);
         this.petBtn = new ImgButton(UIManager.getMultiUISkin("petModuleMenu"));
         this.petBtn.name = "petModuleMenu";
         this.petBtn.setToolTip(Globalization.getString("user.11"),UISprite.RIGHT_MIDDLE);
         addChild(this.menuBox);
         this.childSp = new Sprite();
         this.taskBtn = new ImgButton(UIManager.getMultiUISkin("task"));
         this.friendBtn = new ImgButton(UIManager.getMultiUISkin("friend"));
         this.rankBtn = new ImgButton(UIManager.getMultiUISkin("rank"));
         this.guildBtn = new ImgButton(UIManager.getMultiUISkin("guild"));
         this.onHookBtn = new ImgButton(UIManager.getMultiUISkin("experience"));
         this.onHookBtn.setToolTip(Globalization.getString("button.9"),UISprite.RIGHT_MIDDLE);
         this.astrolabeBtn = new ImgButton(UIManager.getMultiUISkin("astrolabe"));
         this.astrolabeBtn.setToolTip(Globalization.getString("button.12"),UISprite.RIGHT_MIDDLE);
         this.buttons = [this.partnerBtn,this.petBtn,this.spiritBtn,this.bagBtn,this.formationBtn,this.stoneBtn,this.strengthenBtn,this.astrolabeBtn,this.studyBtn,this.socialBtn,this.teamBtn,this.personBtn,this.onHookBtn];
         this.battleTestBtn = new Button("战斗测试",null,50);
         addChild(this.battleTestBtn);
         this.battleTestBtn.y = -120;
         this.battleTestBtn.x = -140;
         this.btnHideAll = new Button("隐藏ALL",null,62);
         this.btnHideAll.setSize(62,62);
         this.btnHideAll.x = -70;
         this.btnHideAll.y = -150;
         this.btnHideAll.buttonMode = Config.battelDebug;
         this.btnHideAll.alpha = 0;
         Config.battelDebug && this.btnHideAll.addEventListener(MouseEvent.CLICK,this.onBtnHideAllClick);
         Config.battelDebug && addChild(this.btnHideAll);
         this.setTestBtnVisible(false);
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.initMediator();
      }
      
      public function showNoticeButtons(param1:Dictionary) : void
      {
         var _loc3_:String = null;
         var _loc4_:ImgButton = null;
         var _loc2_:uint = 0;
         for(_loc3_ in param1)
         {
            _loc4_ = param1[_loc3_];
            BehaviorManager.getInstance().removeBehavior(GlowBehavior,_loc4_);
            _loc4_.parent && removeChild(_loc4_);
            _loc4_.x = -Core.stgW / 2 + _loc4_.width * _loc2_ + 5;
            _loc4_.y = -150;
            BehaviorManager.getInstance().addBehaviorAt(GlowBehavior,_loc4_,{
               "duration":0.5,
               "glowMaxFilter":{
                  "strength":1.5,
                  "color":16711680
               },
               "glowMinFilter":{
                  "strength":1.5,
                  "color":16711680
               }
            });
            addChild(_loc4_);
            _loc2_++;
         }
      }
      
      public function showUnreadMail(param1:int) : void
      {
         this.unReadMailLbl = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x3c3c3c],false);
         this.unReadMailLbl.autoSize = TextFieldAutoSize.CENTER;
         this.unReadMailLbl.width = 26;
         this.unReadMailLbl.mouseEnabled = false;
         this.unReadMailLbl.height = 15;
         this.unReadMailLbl.x = 34;
         this.bgSkin = UIManager.getUISkin("mail_Bg");
         this.bgSkin.x = 20;
         this.unReadMailLbl.text = param1.toString();
      }
      
      public function clearNoticeButtons(param1:Dictionary) : void
      {
         var _loc2_:String = null;
         var _loc3_:ImgButton = null;
         for(_loc2_ in param1)
         {
            _loc3_ = param1[_loc2_];
            _loc3_.unSetToolTip();
            _loc3_.parent && removeChild(_loc3_);
            delete param1[_loc2_];
         }
      }
      
      public function showPetTip() : void
      {
         if(this.petTitle)
         {
            this.petTitle.parent && this.petTitle.parent.removeChild(this.petTitle);
            this.petTitle.dispose();
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
         {
            this.petTitle = UIManager.getUISkin("callupPet");
            this.petTitle.x = this.petBtn.x + 24;
            this.petTitle.y = this.petBtn.y - 30;
            this.menuBox.addChild(this.petTitle);
         }
      }
      
      public function showSpiritAwardTip() : void
      {
         if(this.spiritAwardTitle)
         {
            this.spiritAwardTitle.parent && this.spiritAwardTitle.parent.removeChild(this.spiritAwardTitle);
            this.spiritAwardTitle.dispose();
         }
         if(MainData.getInstance().spiritGroupData.available && MainData.getInstance().spiritGroupData.canReward)
         {
            this.spiritAwardTitle = UIManager.getUISkin("spiritAward");
            this.spiritAwardTitle.x = this.spiritBtn.x + 24;
            this.spiritAwardTitle.y = this.spiritBtn.y - 30;
            this.menuBox.addChild(this.spiritAwardTitle);
         }
      }
      
      public function showButtons(param1:Array) : void
      {
         var _loc5_:ImgButton = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:Number = 0;
         while(this.menuBox.numChildren)
         {
            this.menuBox.removeChildAt(0);
         }
         if(this.petTitle)
         {
            this.petTitle.parent && this.petTitle.parent.removeChild(this.petTitle);
            this.petTitle.dispose();
         }
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_];
            if(BehaviorManager.getInstance().listBehaviors(_loc5_).length > 0)
            {
               BehaviorManager.getInstance().removeBehavior(FloatBehavior,_loc5_);
            }
            _loc5_.y = -_loc5_.height;
            _loc5_.x = _loc3_;
            if(BehaviorManager.getInstance().listBehaviors(_loc5_).length > 0)
            {
               BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,_loc5_,0.5,0,5);
            }
            if(_loc5_.name == "petModuleMenu")
            {
               if(MainData.getInstance().petDeputyData.cd_status == "F")
               {
                  if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
                  {
                     this.petTitle = UIManager.getUISkin("callupPet");
                     this.petTitle.x = _loc5_.x + 24;
                     this.petTitle.y = _loc5_.y - 30;
                     this.menuBox.addChild(this.petTitle);
                  }
               }
            }
            this.menuBox.addChild(_loc5_);
            _loc3_ += _loc5_.width + 5;
            _loc4_++;
         }
         this.menuBox.x = -_loc3_ - 5;
         this.menuBox.y = this.expBar.y - 5;
      }
      
      public function showButton(param1:ImgButton, param2:Function = null) : void
      {
         if(BehaviorManager.getInstance().listBehaviors(param1).length > 0)
         {
            BehaviorManager.getInstance().removeBehavior(FloatBehavior,param1);
            BehaviorManager.getInstance().removeBehavior(GlowBehavior,param1);
         }
         this._menuShowOver = param2;
         var _loc3_:int = this.buttons.indexOf(param1);
         if(_loc3_ == -1)
         {
            return;
         }
         var _loc4_:Point = this.menuBox.globalToLocal(new Point(Core.stgW / 2,Core.stgH / 2));
         param1.x = _loc4_.x;
         param1.y = _loc4_.y;
         Core.mainView.mouseChildren = false;
         Core.mainView.mouseEnabled = false;
         Core.mainView.mouseChildren = false;
         this.menuBox.addChild(param1);
         var _loc5_:MovieClip = AssetManager.getMc("MenuShowPlay_MC");
         _loc5_.x = _loc4_.x + param1.width / 2;
         _loc5_.y = _loc4_.y + param1.height / 2;
         this.menuBox.addChild(_loc5_);
         this.playButtonMC(_loc5_,this.buttonShowPlayMC,_loc3_);
      }
      
      private function buttonShowPlayMC(param1:int) : void
      {
         var _loc2_:ImgButton = this.buttons[param1] as ImgButton;
         TweenLite.to(_loc2_,2,{
            "x":this.getBtnCurX(param1),
            "y":-_loc2_.height
         });
         var _loc3_:Number = 0;
         var _loc4_:int = int(this.buttons.length);
         TweenLite.to(this.menuBox,0.8,{
            "x":this.menuBox.x - _loc2_.width - 5,
            "delay":1,
            "onComplete":this.showAddMC,
            "onCompleteParams":[param1]
         });
         var _loc5_:uint = param1 + 1;
         while(_loc5_ < _loc4_)
         {
            if(this.buttons[_loc5_].parent)
            {
               if(BehaviorManager.getInstance().listBehaviors(this.buttons[_loc5_]).length > 0)
               {
                  BehaviorManager.getInstance().removeBehavior(FloatBehavior,this.buttons[_loc5_]);
                  _loc3_ = this.buttons[_loc5_].x + _loc2_.width + 5;
                  TweenLite.to(this.buttons[_loc5_],0.8,{
                     "x":_loc3_,
                     "delay":1,
                     "onComplete":this.changePositionHandler,
                     "onCompleteParams":[this.buttons[_loc5_]]
                  });
               }
               else
               {
                  _loc3_ = this.buttons[_loc5_].x + _loc2_.width + 5;
                  TweenLite.to(this.buttons[_loc5_],0.8,{
                     "x":_loc3_,
                     "delay":1
                  });
               }
            }
            _loc5_++;
         }
      }
      
      private function changePositionHandler(param1:ImgButton) : void
      {
         BehaviorManager.getInstance().addBehaviorAt(FloatBehavior,param1,0.5,0,5);
      }
      
      public function showAddMC(param1:int, param2:Function = null) : void
      {
         var btn:ImgButton;
         var mc:MovieClip;
         var index:int = param1;
         var func:Function = param2;
         func && (this._menuShowOver = func);
         btn = this.buttons[index] as ImgButton;
         Core.mainView.mouseChildren = false;
         Core.mainView.mouseEnabled = false;
         mc = AssetManager.getMc("MenuAddPlay_MC");
         mc.x = btn.x + btn.width / 2 + 5;
         mc.y = btn.y + btn.height / 2 + 5;
         this.menuBox.addChild(mc);
         this.playButtonMC(mc,function(param1:Object):void
         {
            _menuShowOver && _menuShowOver(param1);
            Core.mainView.mouseChildren = true;
            Core.mainView.mouseEnabled = true;
         },btn);
      }
      
      private function playButtonMC(param1:MovieClip, param2:Function = null, param3:Object = null) : void
      {
         var over:Function = null;
         var mc:MovieClip = param1;
         var overFunc:Function = param2;
         var param:Object = param3;
         over = function():void
         {
            mc.addFrameScript(mc.totalFrames - 1,null);
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            overFunc && overFunc(param);
         };
         mc.addFrameScript(mc.totalFrames - 1,over);
      }
      
      public function moveButton(param1:ImgButton, param2:Function) : void
      {
         this._menuShowOver = param2;
         Core.mainView.mouseChildren = false;
         Core.mainView.mouseEnabled = false;
         var _loc3_:Point = globalToLocal(new Point(Core.stgW / 2,Core.stgH / 2));
         param1.x = _loc3_.x;
         param1.y = _loc3_.y;
         addChild(param1);
         var _loc4_:MovieClip = AssetManager.getMc("MenuShowPlay_MC");
         _loc4_.x = _loc3_.x + param1.width / 2;
         _loc4_.y = _loc3_.y + param1.height / 2;
         addChild(_loc4_);
         this.playButtonMC(_loc4_,this.playSecondMenu,param1);
      }
      
      private function playSecondMenu(param1:ImgButton) : void
      {
         var tweenOver:Function = null;
         var btn:ImgButton = param1;
         tweenOver = function(param1:ImgButton):void
         {
            param1.parent && param1.parent.removeChild(param1);
            param1.alpha = 1;
            Core.mainView.mouseChildren = true;
            Core.mainView.mouseEnabled = true;
            socialBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            _menuShowOver && _menuShowOver(param1);
         };
         var px:Number = -this.menuBox.width + this.socialBtn.x;
         var py:Number = this.socialBtn.y - 10;
         TweenLite.to(btn,2,{
            "x":px,
            "y":py,
            "onComplete":tweenOver,
            "onCompleteParams":[btn]
         });
         TweenLite.to(btn,0.6,{
            "alpha":0,
            "delay":1.4,
            "onComplete":function():*
            {
               btn.alpha = 1;
            }
         });
      }
      
      private function getBtnCurX(param1:int) : Number
      {
         if(param1 == 0)
         {
            return 0;
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(this.buttons.length);
         var _loc4_:uint = param1 - 1;
         while(_loc4_ >= 0)
         {
            if(this.buttons[_loc4_].parent)
            {
               _loc2_ = this.buttons[_loc4_].x + this.buttons[_loc4_].width + 5;
               break;
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function showBagFull() : void
      {
         if(Boolean(this.fullMC) && Boolean(this.fullMC.parent))
         {
            return;
         }
         this.fullMC = AssetManager.getMc("BagFull");
         this.fullMC.x = this.bagBtn.x + 10;
         this.fullMC.y = this.bagBtn.y - this.fullMC.height + 10;
         this.menuBox.addChild(this.fullMC);
      }
      
      public function hideBagFull() : void
      {
         this.fullMC && this.fullMC.parent && this.fullMC.parent.removeChild(this.fullMC);
         this.fullMC = null;
      }
      
      private function showTwoButtons(param1:Array) : void
      {
         var _loc7_:ImgButton = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:Number = -8;
         while(this.childSp.numChildren)
         {
            this.childSp.removeChildAt(0);
         }
         var _loc4_:UISkin = UIManager.getUISkin("social_bg");
         _loc4_.y = 35;
         this.childSp.addChild(_loc4_);
         var _loc5_:Array = [];
         switch(_loc2_)
         {
            case 1:
               _loc5_ = [57];
               break;
            case 2:
               _loc5_ = [21,95];
               break;
            case 3:
               _loc5_ = [2,60,115];
               break;
            case 4:
               _loc5_ = [-4,37,81,123];
         }
         var _loc6_:uint = 0;
         while(_loc6_ < _loc2_)
         {
            _loc7_ = param1[_loc6_];
            _loc7_.y = 47 - _loc7_.height;
            _loc7_.x = _loc5_[_loc6_];
            _loc7_.alpha = 1;
            this.childSp.addChild(_loc7_);
            _loc6_++;
         }
      }
      
      private function setTestBtnVisible(param1:Boolean) : void
      {
         var _loc3_:Button = null;
         this.isHide = !param1;
         var _loc2_:Array = [this.battleTestBtn];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_)
            {
               _loc3_.visible = param1;
            }
         }
         if(param1)
         {
            this.btnHideAll.alpha = 1;
         }
         else
         {
            this.btnHideAll.alpha = 0;
         }
      }
      
      private function onBtnHideAllClick(param1:MouseEvent) : void
      {
         this.setTestBtnVisible(this.isHide);
      }
      
      public function updateExpProgress(param1:int, param2:int, param3:Boolean = false) : void
      {
         this.expBar.updateProgress(param1,param2,param3);
      }
      
      private function addToStageHandler(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
         this.x = stage.stageWidth;
         this.y = stage.stageHeight;
      }
      
      private function showChildMenu(param1:Number, param2:Number) : void
      {
         if(this.childSp.parent)
         {
            this.menuBox.removeChild(this.childSp);
            return;
         }
         this.menuBox.addChild(this.childSp);
         if(this.menuBox.localToGlobal(new Point(this.socialBtn.x + this.socialBtn.width / 2 - this.childSp.width / 2,-137)).x > Core.stgW)
         {
            this.childSp.x = this.socialBtn.x - this.childSp.width;
         }
         else
         {
            this.childSp.x = this.socialBtn.x - this.childSp.width / 2 + this.socialBtn.width / 2;
         }
         this.childSp.y = -130;
      }
      
      public function showSocialChildSp(param1:Array, param2:Number, param3:Number) : void
      {
         this.showTwoButtons(param1);
         this.showChildMenu(param2,param3);
      }
      
      public function hideChildMenu() : void
      {
         this.childSp.parent && this.menuBox.removeChild(this.childSp);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new BottomCapabilityMediator(BottomCapabilityMediator.NAME,this));
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.hideHandler && this.hideHandler();
      }
   }
}

