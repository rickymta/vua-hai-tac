package game.modules.rideDecoration.view
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.rideDecoration.mediator.DecorationMediator;
   import game.modules.rideDecoration.view.ui.DecorationDeftUI;
   import game.modules.rideDecoration.view.ui.DecorationEquipUI;
   import game.modules.rideDecoration.view.ui.DecorationSuitUI;
   import game.modules.rideDecoration.view.ui.DecorationgInheritPane;
   import game.modules.rideDecoration.view.ui.PositionStrengthUI;
   import game.mvc.AppFacade;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class RideDecorationPane extends UISprite
   {
      
      public var decorationUI:DecorationEquipUI;
      
      public var decorationDeft:DecorationDeftUI;
      
      public var decorationInherit:DecorationgInheritPane;
      
      private var _rightLayer:Sprite;
      
      private var _tab:TabPane;
      
      private var _suitUI:DecorationSuitUI;
      
      public var strengthUI:PositionStrengthUI;
      
      public var _natureUI:DecorationSuitUI;
      
      public var _inheritUI:DecorationSuitUI;
      
      public var pageNum:int;
      
      public function RideDecorationPane()
      {
         super();
         this.isLive = false;
         AppFacade.instance.registerMediator(new DecorationMediator(this));
      }
      
      public function initUI() : void
      {
         var _loc1_:Button = new Button(Globalization.getString("Globalization.60"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         _loc1_.setTextOffset(0,-1);
         _loc1_.x = 598;
         _loc1_.y = 18;
         this.addChild(_loc1_);
         _loc1_.addEventListener(MouseEvent.CLICK,this.onIntroClick);
         this.decorationUI = new DecorationEquipUI();
         this.decorationUI.y = 40;
         this.addChild(this.decorationUI);
         this._rightLayer = new Sprite();
         this._rightLayer.x = 360;
         this._rightLayer.y = 35;
         this.addChild(this._rightLayer);
         this._tab = new TabPane([Globalization.getString("decotation.2"),Globalization.getString("Strengthen.33"),Globalization.getString("refine.1"),Globalization.getString("houseDecoration.1")],0,56);
         this._tab.y = 6;
         this._tab.addEventListener(TabEvent.Tab_IndexChange,this.onTapChangeHandler);
         this._rightLayer.addChild(this._tab);
         this.decorationDeft = new DecorationDeftUI();
         this.decorationDeft.y = 40;
         this.decorationDeft.visible = false;
         this.addChild(this.decorationDeft);
         this.decorationInherit = new DecorationgInheritPane();
         this.decorationInherit.y = 40;
         this.decorationInherit.visible = false;
         this.addChild(this.decorationInherit);
         this._suitUI = new DecorationSuitUI(0);
         this._suitUI.y = 5;
         this._rightLayer.addChild(this._suitUI);
         this._suitUI.addEventListener(DecorationSuitUI.CHANGEPANGNUM,this.suitUIHanlder);
         this._natureUI = new DecorationSuitUI(2);
         this._natureUI.y = 5;
         this._natureUI.visible = false;
         this._rightLayer.addChild(this._natureUI);
         this._natureUI.addEventListener(DecorationSuitUI.CHANGEPANGNUM,this.suitUIHanlder);
         this._inheritUI = new DecorationSuitUI(2);
         this._inheritUI.y = -1;
         this._tab.addToTab(this._inheritUI,3);
         this._inheritUI.addEventListener(DecorationSuitUI.CHANGEPANGNUM,this.suitUIHanlder);
         this.strengthUI = new PositionStrengthUI();
         this.strengthUI.y = 5;
         this.decorationUI.strengthHandler = this.posStrentgth;
      }
      
      private function suitUIHanlder(param1:DataEvent) : void
      {
         this.pageNum = int(param1.data);
      }
      
      private function onIntroClick(param1:MouseEvent) : void
      {
         var _loc2_:DecorationIntroWin = new DecorationIntroWin();
         PopUpCenter.addPopUp(DecorationIntroWin.NAME,_loc2_,true,true);
      }
      
      private function onTapChangeHandler(param1:Event) : void
      {
         if(this._tab.selectedIndex == 0)
         {
            this._natureUI.parent && this._natureUI.parent.removeChild(this._natureUI);
            this.strengthUI.parent && this.strengthUI.parent.removeChild(this.strengthUI);
            this._rightLayer.addChild(this._suitUI);
            this._suitUI.setPage(this.pageNum);
            this.decorationUI.showClickIcon(false);
            this.decorationUI.setSelect(0);
            this.decorationUI.visible = true;
            this.decorationDeft.visible = false;
            this.decorationInherit.visible = false;
         }
         else if(this._tab.selectedIndex == 1)
         {
            this._suitUI.parent && this._suitUI.parent.removeChild(this._suitUI);
            this._natureUI.parent && this._natureUI.parent.removeChild(this._natureUI);
            this._rightLayer.addChild(this.strengthUI);
            this.decorationUI.showClickIcon(true);
            this.strengthUI.updateStrengthData(1);
            this.decorationUI.setSelect(1);
            this.decorationUI.visible = true;
            this.decorationDeft.visible = false;
            this.decorationInherit.visible = false;
         }
         else if(this._tab.selectedIndex == 2)
         {
            this._natureUI.visible = true;
            this._suitUI.parent && this._suitUI.parent.removeChild(this._suitUI);
            this.strengthUI.parent && this.strengthUI.parent.removeChild(this.strengthUI);
            this.decorationUI.visible = false;
            this.decorationInherit.visible = false;
            this.decorationDeft.visible = true;
            this._rightLayer.addChild(this._natureUI);
            this._natureUI.setPage(this.pageNum);
         }
         else if(this._tab.selectedIndex == 3)
         {
            this.decorationInherit.visible = true;
            this.decorationUI.visible = false;
            this.decorationDeft.visible = false;
            this._natureUI.setState();
            this.decorationDeft.clearInfo();
            this._suitUI.parent && this._suitUI.parent.removeChild(this._suitUI);
            this._natureUI.parent && this._natureUI.parent.removeChild(this._natureUI);
            this.strengthUI.parent && this.strengthUI.parent.removeChild(this.strengthUI);
            this._inheritUI.setPage(this.pageNum);
         }
      }
      
      public function posStrentgth(param1:int) : void
      {
         this.strengthUI.updateStrengthData(param1);
      }
   }
}

