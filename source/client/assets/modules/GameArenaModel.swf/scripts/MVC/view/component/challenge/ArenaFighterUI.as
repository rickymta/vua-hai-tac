package MVC.view.component.challenge
{
   import MVC.model.ArenaMainDataProxy;
   import arenaConst.ArenaConst;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.StyleSheet;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import mmo.utils.AutoLoadBmp;
   import model.ArenaFighterModel;
   import netVO.BattleRequestVOOfArena;
   import util.DisplayHelper;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class ArenaFighterUI extends UISprite
   {
      
      private var _data:ArenaFighterModel;
      
      private var _info:Label;
      
      private var _img:AutoLoadBmp;
      
      private var bg:UISkin;
      
      public var paiming:Label;
      
      public var level:Label;
      
      public var heroNameValue:Label;
      
      public var mingziSkin:UISkin;
      
      public var hotArea:UISprite;
      
      public var imageSkin:UISkin;
      
      public var luckIcon:LuckPostionIcon;
      
      public function ArenaFighterUI()
      {
         super();
         this.addUI();
         this.hotArea.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.hotArea.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.hotArea.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.buttonMode = true;
      }
      
      private function addUI() : void
      {
         this.imageSkin = UIManager.getUISkin("icon_bg");
         this.imageSkin.y = 23;
         this.addChild(this.imageSkin);
         this.hotArea = new UISprite();
         this.hotArea.y = 23;
         this.addChild(this.hotArea);
         if(!this._img)
         {
            this._img = new AutoLoadBmp();
         }
         if(!this._img.parent)
         {
            this.hotArea.addChild(this._img);
         }
         this.mingziSkin = UIManager.getUISkin("descBorder");
         this.mingziSkin.x = 0;
         this.mingziSkin.y = 0;
         this.mingziSkin.width = 70;
         this.mingziSkin.height = 22;
         this.addChild(this.mingziSkin);
         this.paiming = new Label("",TextFormatLib.format_0x00FF00_12px_center,[FilterLib.glow_0x272727],false);
         this.paiming.width = 70;
         this.paiming.height = 22;
         this.paiming.x = 0;
         this.paiming.y = 2;
         this.addChild(this.paiming);
         this.level = new Label("",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.level.x = 0;
         this.level.y = 91;
         this.level.width = 70;
         this.level.height = 22;
         this.addChild(this.level);
         this.heroNameValue = new Label("",TextFormatLib.white_12px_center,[FilterLib.glow_0x272727],false);
         this.heroNameValue.width = 94;
         this.heroNameValue.height = 22;
         this.heroNameValue.x = -12;
         this.heroNameValue.y = 106;
         this.addChild(this.heroNameValue);
         var _loc1_:StyleSheet = new StyleSheet();
         _loc1_.setStyle("a:link",{
            "color":"#FFB932",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         this.heroNameValue.styleSheet = _loc1_;
         this.heroNameValue.addEventListener(MouseEvent.CLICK,this.handleClick);
         this.bg = UIManager.getUISkin("focus_general");
         this.bg.width = 69;
         this.bg.height = 69;
         this.bg.x = 1;
         this.bg.y = 23;
         this.bg.visible = false;
         this.addChild(this.bg);
         this.luckIcon = new LuckPostionIcon();
         this.addChild(this.luckIcon);
         this.luckIcon.x = -this.luckIcon.width / 2;
         this.luckIcon.y = -this.luckIcon.height / 2;
         this.luckIcon.visible = false;
      }
      
      private function removeUI() : void
      {
      }
      
      public function reset() : void
      {
         this._info.text = "";
         this.paiming.text = "";
         DisplayHelper.removeFromStage(this._img);
         DisplayHelper.removeFromStage(this.hotArea);
         this.luckIcon.visible = false;
      }
      
      override public function dispose() : void
      {
         this.heroNameValue.removeEventListener(MouseEvent.CLICK,this.handleClick);
         super.dispose();
         this.bg.filters = [];
      }
      
      protected function handleClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         Menu.hide();
         var _loc2_:Point = this.heroNameValue.localToGlobal(new Point(param1.localX,param1.localY));
         AppFacade.instance.sendNotification(ArenaConst.ARENA_SHOW_PLAYER_MENU,{
            "uid":this._data.id,
            "position":_loc2_
         });
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.hotArea.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.bg.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.hotArea.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.bg.visible = false;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc4_:BattleRequestVOOfArena = null;
         var _loc5_:BattleRequestVOOfArena = null;
         var _loc2_:uint = 0;
         var _loc3_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc3_ != null)
         {
            if(_loc3_.arenaModel.isBattleInCD)
            {
               _loc4_ = new BattleRequestVOOfArena();
               _loc4_.postion = this._data.position;
               _loc4_.autoClearCD = false;
               _loc4_.bugChallengeNum = 0;
               _loc4_.uid = this._data.id;
               AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_ARENA_CD_TIME_ASK_WINDOW,_loc4_);
            }
            else if(_loc3_.arenaModel.playNum <= 0)
            {
               AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_BUY_ARENA_BATTLE_NUMBER);
            }
            else if(_loc3_.arenaModel.isInReward)
            {
               AppFacade.instance.sendNotification(ArenaConst.SHOW_UI_IN_REWARD_TIME);
            }
            else if(MainData.getInstance().ownFormationsData.curFormationHasHero())
            {
               _loc5_ = new BattleRequestVOOfArena();
               _loc5_.postion = this._data.position;
               _loc5_.autoClearCD = false;
               _loc5_.bugChallengeNum = 0;
               _loc5_.uid = this._data.id;
               AppFacade.instance.sendNotification(ArenaConst.ARENA_REQUEST_BATTLE,_loc5_);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("arena.15"),
                  "textFormat":TextFormatLib.red_14px
               });
            }
         }
      }
      
      public function get data() : ArenaFighterModel
      {
         return this._data;
      }
      
      public function set data(param1:ArenaFighterModel) : void
      {
         this._data = param1;
         this.level.text = "Lv." + this._data.level;
         var _loc2_:StyleSheet = new StyleSheet();
         _loc2_.setStyle("a:link",{
            "color":"#FFFFFF",
            "fontSize":"12"
         });
         _loc2_.setStyle("a:hover",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc2_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc2_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         this.heroNameValue.styleSheet = _loc2_;
         this.heroNameValue.htmlText = HTMLForTextField.getHerfTag(HTMLForTextField.getUnderlineTag(this._data.name),"event:playRecord");
         this.paiming.text = this._data.position.toString();
         var _loc3_:String = this._data.bigHeadImgURL;
         if(Core.dataLib.chkData(UrlManager.getHeroUrl(_loc3_)))
         {
            this._img.bitmapData = Core.dataLib.getImgData(UrlManager.getHeroUrl(_loc3_));
         }
         else
         {
            this._img.setUrl(UrlManager.getHeroUrl(_loc3_));
         }
      }
      
      private function complete_Handler() : void
      {
         this._img.bitmapData = Core.dataLib.getImgData(UrlManager.getHeroUrl(this._data.bigHeadImgURL));
      }
   }
}

