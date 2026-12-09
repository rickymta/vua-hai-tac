package MVC.view.component
{
   import MVC.model.ArenaMainDataProxy;
   import arenaConst.ArenaConst;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import model.PrizeInfoOfArena;
   import util.ArenaPrizeCaculator;
   import util.Globalization;
   
   public class ArenaMainView extends UISprite
   {
      
      private var baseInfo:ArenaPlayerInfo;
      
      public var window:ArenaChallengePannel;
      
      private var title:UISkin;
      
      private var exitButton:Button;
      
      private var broadSkin:UISkin;
      
      public var prizeInfo:GetPrizeComponent;
      
      public var jianglixinxiLabel:Label;
      
      public var jianglixinxi:Label;
      
      public function ArenaMainView()
      {
         super();
         this.addUI();
      }
      
      public function refresh() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:PrizeInfoOfArena = null;
         this.baseInfo.refresh();
         this.window.refresh();
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            _loc2_ = _loc1_.arenaModel.currentPosition;
            _loc3_ = ArenaPrizeCaculator.getPrize(_loc2_);
            this.jianglixinxi.text = _loc3_.toShowString();
            if(!_loc1_.arenaModel.isInReward && _loc1_.arenaModel.rewardTime > 0)
            {
               this.prizeInfo.setLeftTime(_loc1_.arenaModel.rewardTime);
            }
            else
            {
               this.prizeInfo.setLeftTime(0);
            }
         }
      }
      
      public function refreshMyName() : void
      {
         this.baseInfo.niChengValue.text = MainData.getInstance().userData.uname;
      }
      
      public function stageResize() : void
      {
         if(this.window != null)
         {
            this.window.x = Core.stgW - this.window.width - 15;
            this.window.y = Core.stgH * 0.247;
         }
         if(this.exitButton != null)
         {
            this.exitButton.x = Core.stgW - this.exitButton.width - 20;
         }
         if(this.broadSkin != null)
         {
            this.broadSkin.x = Core.stgW - this.broadSkin.width - 70;
            this.broadSkin.y = Core.stgH * 0.117;
         }
         if(this.jianglixinxiLabel != null)
         {
            this.jianglixinxiLabel.x = this.broadSkin.x + 80;
            this.jianglixinxiLabel.y = Core.stgH * 0.121;
         }
         if(this.jianglixinxi != null)
         {
            this.jianglixinxi.x = this.jianglixinxiLabel.x + this.jianglixinxiLabel.width + 5;
            this.jianglixinxi.y = Core.stgH * 0.121;
         }
         if(this.prizeInfo != null)
         {
            this.prizeInfo.x = this.broadSkin.x + 180;
            this.prizeInfo.y = Core.stgH * 0.151;
         }
      }
      
      private function addUI() : void
      {
         if(this.broadSkin == null)
         {
            this.broadSkin = UIManager.getUISkin("text_bg_2");
            this.broadSkin.x = 730;
            this.broadSkin.y = 77;
         }
         if(!this.broadSkin.parent)
         {
            this.addChild(this.broadSkin);
         }
         this.broadSkin.width = 465;
         this.broadSkin.height = 45;
         if(this.title == null)
         {
            this.title = UIManager.getUISkin("jingjichang");
            this.addChild(this.title);
            this.title.y = 20;
         }
         if(!this.baseInfo)
         {
            this.baseInfo = new ArenaPlayerInfo();
         }
         if(!this.baseInfo.parent)
         {
            this.baseInfo.x = -5;
            this.baseInfo.y = 60;
            this.addChild(this.baseInfo);
         }
         if(!this.window)
         {
            this.window = new ArenaChallengePannel();
         }
         if(!this.window.parent)
         {
            this.addChild(this.window);
         }
         if(this.exitButton == null)
         {
            this.exitButton = new Button("",null,45,UIManager.getMultiUISkin("btn_return"));
            this.addChild(this.exitButton);
            this.exitButton.x = Core.stgW - this.exitButton.width - 20;
            this.exitButton.y = 5;
            this.exitButton.addEventListener(MouseEvent.CLICK,this.handleExitClick);
         }
         this.jianglixinxiLabel = new Label(Globalization.getString("arena.41") + ":",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.jianglixinxiLabel.x = 810;
         this.jianglixinxiLabel.y = Core.stgH * 0.121;
         this.addChild(this.jianglixinxiLabel);
         this.jianglixinxi = new Label("",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.jianglixinxi.x = this.jianglixinxiLabel.x + this.jianglixinxiLabel.width + 5;
         this.jianglixinxi.y = Core.stgH * 0.121;
         this.addChild(this.jianglixinxi);
         this.stageResize();
         if(!this.prizeInfo)
         {
            this.prizeInfo = new GetPrizeComponent();
         }
         this.prizeInfo.x = 900;
         this.prizeInfo.y = 100;
         if(!this.prizeInfo.parent)
         {
            this.addChild(this.prizeInfo);
         }
      }
      
      protected function handleExitClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_QUIT);
      }
   }
}

