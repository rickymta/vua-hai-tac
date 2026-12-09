package game.modules.pirateArena.view
{
   import com.greensock.TweenLite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.pirateArena.PirateArenaManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FightingRank extends UISprite
   {
      
      public static var openBtn:ImgButton;
      
      public static var hideBtn:ImgButton;
      
      private var _listPanel:UISprite;
      
      private var _itemArr:Array = [];
      
      private var _timeTxt:Label;
      
      private var _timer:CountTimer;
      
      public var tabBar:TabPane;
      
      private var _myRankTxt:Label;
      
      private var _currentIntegraTxt:Label;
      
      private var _getRYtxt:Label;
      
      private var _currentSuccessNumTxt:Label;
      
      private var _bg:UISkin;
      
      private var _split:UISkin;
      
      private var _uiSP:UISprite;
      
      private var _rankItemArr:Array = [];
      
      public function FightingRank()
      {
         super();
         this.initUI();
      }
      
      public static function btnVisible(param1:Boolean) : void
      {
         openBtn.visible = !openBtn.visible;
         hideBtn.visible = !hideBtn.visible;
      }
      
      private function initUI() : void
      {
         this._uiSP = new UISprite();
         this._bg = UIManager.getUISkin("bg");
         this._uiSP.addChild(this._bg);
         this._split = UIManager.getUISkin("split_line");
         this._split.width = 210;
         this._split.x = 25;
         this._split.y = 113;
         this._uiSP.addChild(this._split);
         this.tabBar = new TabPane([Globalization.getString("arenas.11"),Globalization.getString("arenas.12")],0,80,20);
         this.tabBar.y = 3;
         this.tabBar.Gap = 5;
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeData_Handler);
         this._uiSP.addChild(this.tabBar);
         this.tabBar.setTabActive(0,true);
         this._listPanel = new UISprite();
         this._listPanel.y = -10;
         var _loc1_:ScrollPane = new ScrollPane(this._uiSP.width,this._uiSP.height - 105);
         _loc1_.y = 10;
         _loc1_.addToPane(this._listPanel);
         _loc1_.alwaysHideScrollBar = false;
         this._uiSP.addChild(_loc1_);
         this._myRankTxt = new Label();
         this._myRankTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
         this._myRankTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.4"),0);
         this._myRankTxt.x = 35;
         this._myRankTxt.y = 120;
         this._uiSP.addChild(this._myRankTxt);
         this._currentIntegraTxt = new Label();
         this._currentIntegraTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
         this._currentIntegraTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.5"),0);
         this._currentIntegraTxt.x = this._myRankTxt.x;
         this._currentIntegraTxt.y = this._myRankTxt.y + this._myRankTxt.textHeight + 10;
         this._uiSP.addChild(this._currentIntegraTxt);
         this._getRYtxt = new Label();
         this._getRYtxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
         this._getRYtxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.7"),0);
         this._getRYtxt.x = this._myRankTxt.x + 100;
         this._getRYtxt.y = this._myRankTxt.y;
         this._uiSP.addChild(this._getRYtxt);
         this._currentSuccessNumTxt = new Label();
         this._currentSuccessNumTxt.defaultTextFormat = TextFormatLib.format_0xFFFFFF_s12px;
         this._currentSuccessNumTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.6"),0);
         this._currentSuccessNumTxt.x = this._currentIntegraTxt.x + 100;
         this._currentSuccessNumTxt.y = this._currentIntegraTxt.y;
         this._uiSP.addChild(this._currentSuccessNumTxt);
         this.addChild(this._uiSP);
         openBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         openBtn.x = 240;
         openBtn.y = -17;
         openBtn.visible = false;
         openBtn.addEventListener(MouseEvent.CLICK,this.onOpenHideClick);
         this.addChild(openBtn);
         hideBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         hideBtn.addEventListener(MouseEvent.CLICK,this.onOpenHideClick);
         hideBtn.x = openBtn.x;
         hideBtn.y = openBtn.y;
         this.addChild(hideBtn);
      }
      
      private function onOpenHideClick(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case openBtn:
               TweenLite.to(this._uiSP,0.2,{"x":0});
               openBtn.visible = false;
               hideBtn.visible = true;
               break;
            case hideBtn:
               TweenLite.to(this._uiSP,0.2,{"x":this.width});
               openBtn.visible = true;
               hideBtn.visible = false;
         }
      }
      
      private function changeData_Handler(param1:Event) : void
      {
         var _loc2_:uint = uint(this.tabBar.selectedIndex);
         this.updateRankInFo();
      }
      
      public function close() : void
      {
         this._bg.dispose();
         this._split.dispose();
         while(this._listPanel.numChildren > 0)
         {
            this._listPanel.removeChildAt(0);
         }
         if(Core.stg.contains(hideBtn))
         {
            Core.stg.removeChild(hideBtn);
            hideBtn.dispose();
            hideBtn = null;
         }
         if(Core.stg.contains(openBtn))
         {
            Core.stg.removeChild(openBtn);
            openBtn.dispose();
            openBtn = null;
         }
      }
      
      public function updateRankInFo() : void
      {
         var _loc3_:FightingRankItem = null;
         while(this._listPanel.numChildren > 0)
         {
            this._listPanel.removeChildAt(0);
         }
         var _loc1_:Array = [];
         if(this.tabBar.selectedIndex == 1)
         {
            _loc1_ = PirateArenaManager.winstreakList;
         }
         else
         {
            _loc1_ = PirateArenaManager.creditsList;
         }
         this._rankItemArr.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = new FightingRankItem(_loc1_[_loc2_]);
            if(this._rankItemArr.length > 0)
            {
               _loc3_.y = this._rankItemArr[_loc2_ - 1].y + this._rankItemArr[_loc2_ - 1].height;
            }
            this._listPanel.addChild(_loc3_);
            this._rankItemArr.push(_loc3_);
            _loc3_.setAttactLink(!PirateArenaManager.isAutoAttack);
            _loc2_++;
         }
         if(this.tabBar.selectedIndex == 1)
         {
            this._myRankTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.4"),PirateArenaManager.mySuccessRankNum);
         }
         else
         {
            this._myRankTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.4"),PirateArenaManager.myRankIntegralNum);
         }
         this._currentIntegraTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.5"),PirateArenaManager.myRankIntegral);
         this._getRYtxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.7"),PirateArenaManager.myRyNum);
         this._currentSuccessNumTxt.htmlText = StringUtil.substitute(Globalization.getString("arenas.6"),PirateArenaManager.mySuccessNum);
      }
      
      public function updateAttackLink() : void
      {
         var _loc1_:FightingRankItem = null;
         for each(_loc1_ in this._rankItemArr)
         {
            _loc1_.setAttactLink(!PirateArenaManager.isAutoAttack);
         }
      }
   }
}

