package devilfruittreemodule.mvc.view.components
{
   import com.greensock.TweenLite;
   import devilfruittreemodule.mvc.controller.DataCommonReadyCommand;
   import devilfruittreemodule.mvc.controller.StartupCommand;
   import devilfruittreemodule.mvc.model.DataProxy;
   import devilfruittreemodule.mvc.model.ServiceProxy;
   import devilfruittreemodule.mvc.view.DevilFruitTreeMediator;
   import devilfruittreemodule.mvc.view.utils.GL;
   import devilfruittreemodule.mvc.view.utils.Texture;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.VectorUtilities;
   
   public class DevilFruitTreeComp extends ModulePart
   {
      
      public static const NAME:String = "devilfruittreemodule.mvc.view.components.DevilFruitTreeComp";
      
      public static const BTN_HELP:String = "btnHelp";
      
      public static const BTN_REWARD:String = "btnReward";
      
      public static const BTN_RETURN:String = "btnReturn";
      
      public static const BTN_DONATE_GOODS:String = "btnDonateGoods";
      
      public static const BTN_SEND_GOLD:String = "btnSendGold";
      
      public static const BTN_SEND_BELLY:String = "btnSendBelly";
      
      public static const BTN_REFRESH_TOP:String = "btnRefreshTop";
      
      private var _facade:AppFacade;
      
      private var _treeLayer:UISprite;
      
      private var _treeBG:Sprite;
      
      private var _treeMC:UISprite;
      
      private var _treeSayBox:UISprite;
      
      private var _treeSayBG:UISkin;
      
      private var _treeSayLabel:Label;
      
      private var _treeLevel:Label;
      
      private var _btnBG:UISkin;
      
      private var _imgBTNs:Vector.<ImgButton>;
      
      private var _refreshBTN:Button;
      
      private var _killRefreshCD:ImgButton;
      
      private var _refreshCDLabel:Label;
      
      private var _top:TopComp;
      
      private var _growBar:GrowBarComp;
      
      private var _recentDonate:UpdateDonate;
      
      private var _sendComp:SendComp;
      
      private var _arrowUp:MovieClip;
      
      private var _arrowDown:MovieClip;
      
      private var _rewardLabel:Label;
      
      public function DevilFruitTreeComp()
      {
         super();
         isLive = false;
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         var logo:UISkin;
         var imgBTNSkins:Vector.<String>;
         var imgBTNNames:Vector.<String>;
         var timer:Timer;
         var i:int = 0;
         var event:Event = param1;
         if(event)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this._treeLayer = addChild(new UISprite()) as UISprite;
         this._treeLayer.mouseChildren = false;
         this._treeBG = this._treeLayer.addChild(AssetManager.getObject(Texture.TREE_BG) as Sprite) as Sprite;
         this._treeSayBox = this._treeLayer.addChild(new UISprite()) as UISprite;
         this._treeSayBox.visible = false;
         this._treeSayBG = this._treeSayBox.addChild(UIManager.getUISkin(Texture.TREE_SAY_BG)) as UISkin;
         this._treeSayLabel = this._treeSayBox.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._treeSayLabel.x = 10;
         this._treeSayLabel.y = 10;
         this._treeSayLabel.wordWrap = true;
         this._treeSayLabel.width = this._treeSayBG.width - 20;
         this._treeSayBox.x = this._treeBG.width - this._treeSayBox.width >> 1;
         this._treeSayBox.y = -Core.stgH;
         logo = addChild(UIManager.getUISkin(Texture.LOGO)) as UISkin;
         logo.x = 15;
         logo.y = 25;
         this._treeLevel = addChild(new Label("",TextFormatLib.format_0x78ff00_32px_b,[FilterLib.glow_0x000000_b])) as Label;
         this._treeLevel.x = logo.x + logo.width + 4;
         this._treeLevel.y = 24;
         this._btnBG = addChild(UIManager.getUISkin(Texture.TEXT_BG_18)) as UISkin;
         this._btnBG.setSize(540,70);
         this._imgBTNs = new Vector.<ImgButton>(6,true);
         imgBTNSkins = VectorUtilities.getFixedString([Texture.BTN_REWARD,Texture.BTN_HELP,Texture.BTN_RETURN,Texture.BTN_DONATE_GOODS,Texture.BTN_SEND_BELLY,Texture.BTN_SEND_GOLD]);
         imgBTNNames = VectorUtilities.getFixedString([DevilFruitTreeComp.BTN_REWARD,DevilFruitTreeComp.BTN_HELP,DevilFruitTreeComp.BTN_RETURN,DevilFruitTreeComp.BTN_DONATE_GOODS,DevilFruitTreeComp.BTN_SEND_BELLY,DevilFruitTreeComp.BTN_SEND_GOLD]);
         i = 0;
         while(i < 6)
         {
            this._imgBTNs[i] = addChild(new ImgButton(UIManager.getMultiUISkin(imgBTNSkins[i]))) as ImgButton;
            this._imgBTNs[i].name = imgBTNNames[i];
            i++;
         }
         this._refreshCDLabel = addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
         this._killRefreshCD = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_CD))) as ImgButton;
         this._killRefreshCD.name = TopComp.BTN_KILL_REFRESH_CD;
         this._refreshCDLabel.visible = this._killRefreshCD.visible = false;
         this._refreshBTN = addChild(new Button(GL.REFRESH_TOP,null,80,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         this._refreshBTN.name = DevilFruitTreeComp.BTN_REFRESH_TOP;
         this._top = addChild(new TopComp()) as TopComp;
         this._rewardLabel = addChild(new Label("",TextFormatLib.format_0x00FF00_14px)) as Label;
         this._growBar = addChild(new GrowBarComp()) as GrowBarComp;
         this._recentDonate = addChild(new UpdateDonate()) as UpdateDonate;
         this._recentDonate.y = 115;
         this._sendComp = new SendComp();
         this._arrowUp = addChild(AssetManager.getMc(Texture.ARROW_UP) as MovieClip) as MovieClip;
         this._arrowUp.gotoAndStop(1);
         this._arrowUp.visible = false;
         this._arrowDown = addChild(AssetManager.getMc(Texture.ARROW_DOWN) as MovieClip) as MovieClip;
         this._arrowDown.gotoAndStop(1);
         this._arrowDown.visible = false;
         this.layout();
         timer = new Timer(160,1);
         timer.addEventListener(TimerEvent.TIMER_COMPLETE,function():void
         {
            _initMVC();
         });
         timer.start();
      }
      
      public function layout() : void
      {
         var _loc1_:int = 0;
         this._treeLayer.y = Core.stgH;
         this._btnBG.x = Core.stgW - this._btnBG.width >> 1;
         this._btnBG.y = Core.stgH - this._btnBG.height;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ < 3)
            {
               this._imgBTNs[_loc1_].x = Core.stgW - 180 + _loc1_ * 60;
               this._imgBTNs[_loc1_].y = 6;
               if(_loc1_ == 0)
               {
                  this._imgBTNs[_loc1_].x -= 4;
                  this._imgBTNs[_loc1_].y += 10;
               }
            }
            else
            {
               this._imgBTNs[_loc1_].x = this._btnBG.x + 145 + _loc1_ % 3 * 82;
               this._imgBTNs[_loc1_].y = Core.stgH - 65;
               if(_loc1_ == 4)
               {
                  this._imgBTNs[_loc1_].x += 4;
                  this._imgBTNs[_loc1_].y -= 5;
               }
            }
            _loc1_++;
         }
         this._top.x = Core.stgW - this._top.w;
         this._top.y = Core.stgH - this._top.height >> 1;
         this._rewardLabel.x = this._top.x + (this._top.w - this._rewardLabel.textWidth >> 1);
         this._rewardLabel.y = this._top.y - 22;
         this._refreshBTN.x = this._top.x + 10;
         this._refreshBTN.y = this._top.y + this._top.height + 6;
         this._refreshCDLabel.x = this._refreshBTN.x + this._refreshBTN.width + 20;
         this._killRefreshCD.x = this._refreshCDLabel.x + 60;
         this._refreshCDLabel.y = this._refreshBTN.y + 4;
         this._killRefreshCD.y = this._refreshBTN.y + 7;
         this._growBar.x = Core.stgW - this._growBar.width;
         this._growBar.y = Core.stgH - this._growBar.height;
         this._arrowUp.x = this._arrowDown.x = this._growBar.x - 50;
         this._arrowUp.y = this._arrowUp.height;
         this._arrowDown.y = Core.stgH - this._arrowDown.height;
      }
      
      public function rewardLableUpdate(param1:String) : void
      {
         this._rewardLabel.text = param1;
         this._rewardLabel.x = this._top.x + (this._top.w - this._rewardLabel.textWidth >> 1);
      }
      
      public function treeLevelUpdate(param1:int, param2:int, param3:Boolean, param4:int) : void
      {
         var addTreeEffect:Function;
         var init:Boolean = false;
         var treeEffect:MovieClip = null;
         var treeEffectUrl:String = null;
         var styleID:int = param1;
         var level:int = param2;
         var showArrow:Boolean = param3;
         var upLevelStyleID:int = param4;
         var treeStyle:String = Texture.TREE + styleID;
         if(this._treeMC == null || this._treeMC.name != treeStyle)
         {
            addTreeEffect = function():void
            {
               if(_treeMC)
               {
                  treeEffect = _treeMC.addChild(AssetManager.getMc(Texture.TREE_EFFECT + styleID) as MovieClip) as MovieClip;
                  treeEffect.gotoAndPlay(1);
                  TweenLite.from(treeEffect,1,{"alpha":0});
               }
            };
            if(this._treeMC)
            {
               if(this._treeMC.parent)
               {
                  this._treeMC.parent.removeChild(this._treeMC);
               }
               this._treeMC.dispose();
               this._treeMC = null;
            }
            else
            {
               init = true;
            }
            this._treeMC = this._treeLayer.addChildAt(new UISprite(),1) as UISprite;
            this._treeMC.name = treeStyle;
            this._treeMC.addChild(AssetManager.getObject(treeStyle) as Sprite) as Sprite;
            treeEffectUrl = StringUtil.substitute(Texture.TREE_EFFECT_URL,styleID);
            if(Core.dataLib.chkData(treeEffectUrl))
            {
               addTreeEffect();
            }
            else
            {
               Core.dataLib.load([treeEffectUrl],addTreeEffect);
            }
            if(init)
            {
               TweenLite.from(this._treeMC,1,{"alpha":0});
               Core.dataLib.load([Texture.TREE_EFFECT_UP_URL]);
            }
         }
         if(Boolean(upLevelStyleID) && Boolean(Core.dataLib.chkData(Texture.TREE_EFFECT_UP_URL)))
         {
            this.playOnce(Texture.TREE_EFFECT_UP + upLevelStyleID,this._treeLayer);
         }
         this._treeLevel.text = "Lv." + level;
         if(showArrow && init)
         {
            this.arrowState();
         }
      }
      
      public function playOnce(param1:String, param2:DisplayObjectContainer, param3:Number = 0, param4:Number = 0) : void
      {
         var mc:MovieClip = null;
         var className:String = param1;
         var par:DisplayObjectContainer = param2;
         var x:Number = param3;
         var y:Number = param4;
         mc = par.addChild(AssetManager.getMc(className)) as MovieClip;
         mc.x = x;
         mc.y = y;
         TweenLite.to(mc,mc.totalFrames / Core.stg.frameRate,{
            "frame":mc.totalFrames,
            "onComplete":function():void
            {
               mc.stop();
               mc.parent && mc.parent.removeChild(mc);
               mc = null;
            }
         });
      }
      
      public function arrowState() : void
      {
         if(this._treeLayer.y == Core.stgH)
         {
            this._arrowUp.play();
            this._arrowUp.visible = true;
            this._arrowDown.gotoAndStop(1);
            this._arrowDown.visible = false;
         }
         else if(this._treeLayer.y == this._treeBG.height)
         {
            this._arrowUp.gotoAndStop(1);
            this._arrowUp.visible = false;
            this._arrowDown.play();
            this._arrowDown.visible = true;
         }
         else
         {
            this._arrowUp.play();
            this._arrowUp.visible = true;
            this._arrowDown.play();
            this._arrowDown.visible = true;
         }
      }
      
      public function treeSayUpdate(param1:String = null) : void
      {
         if(param1)
         {
            this._treeSayLabel.text = param1;
            this._treeSayBG.height = this._treeSayLabel.y + this._treeSayLabel.textHeight + 30;
            this._treeSayBox.y = -(this._treeLayer.y - this._treeSayBox.height >> 1);
            this._treeSayBox.visible = true;
         }
         else
         {
            this._treeSayBox.visible = false;
         }
      }
      
      public function openSendComp(param1:int, param2:int, param3:Vector.<int>, param4:Number) : void
      {
         this._sendComp.initData(param1,param2,param3,param4);
         PopUpCenter.addPopUp(SendComp.NAME,this._sendComp,true,true);
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
         this._facade.removeMediator(DevilFruitTreeMediator.NAME);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         if(this._sendComp)
         {
            if(this._sendComp.isShow)
            {
               this._sendComp.close();
            }
            this._sendComp.dispose();
            this._sendComp = null;
         }
         if(this._treeMC)
         {
            if(this._treeMC.parent)
            {
               this._treeMC.parent.removeChild(this._treeMC);
            }
            this._treeMC.dispose();
            this._treeMC = null;
         }
      }
      
      public function get treeLayer() : UISprite
      {
         return this._treeLayer;
      }
      
      public function get top() : TopComp
      {
         return this._top;
      }
      
      public function get growBar() : GrowBarComp
      {
         return this._growBar;
      }
      
      public function get recentDonate() : UpdateDonate
      {
         return this._recentDonate;
      }
      
      public function get sendComp() : SendComp
      {
         return this._sendComp;
      }
      
      public function get refreshBTN() : Button
      {
         return this._refreshBTN;
      }
      
      public function get refreshCDLabel() : Label
      {
         return this._refreshCDLabel;
      }
      
      public function get killRefreshCD() : ImgButton
      {
         return this._killRefreshCD;
      }
      
      public function get treeMC() : UISprite
      {
         return this._treeMC;
      }
      
      public function get treeBG() : Sprite
      {
         return this._treeBG;
      }
   }
}

