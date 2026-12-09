package MVC.view.component.topListUI
{
   import arenaConst.ArenaConst;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.text.StyleSheet;
   import game.data.MainData;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import model.toplist.ArenaTopItemModel;
   import util.DisplayHelper;
   import util.HTMLForTextField;
   
   public class ArenaTopListItemUI extends UISprite
   {
      
      private var _data:ArenaTopItemModel;
      
      public var sexImg:UISkin;
      
      public var mingCiValue:Label;
      
      public var mingZiValue:Label;
      
      public var dengjiValue:Label;
      
      private var linkEvent:TextEvent;
      
      public function ArenaTopListItemUI()
      {
         super();
         this.mingCiValue = new Label("1",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.mingCiValue.width = 25;
         this.mingCiValue.height = 20;
         this.mingCiValue.x = -5;
         this.mingCiValue.y = 0;
         this.addChild(this.mingCiValue);
         this.mingZiValue = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center_underline,[FilterLib.glow_0x272727],false);
         this.mingZiValue.addEventListener(MouseEvent.CLICK,this.handleClick);
         this.mingZiValue.x = 52;
         this.mingZiValue.y = 0;
         this.mingZiValue.width = 115;
         this.mingZiValue.height = 20;
         this.addChild(this.mingZiValue);
         var _loc1_:StyleSheet = new StyleSheet();
         _loc1_.setStyle("a:link",{
            "color":"#FFF5CE",
            "fontSize":"12",
            "textDecoration":"underline"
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
         this.mingZiValue.styleSheet = _loc1_;
         this.dengjiValue = new Label("123",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.dengjiValue.x = 120;
         this.dengjiValue.y = 1;
         this.mingCiValue.width = 40;
         this.mingCiValue.height = 20;
         this.addChild(this.dengjiValue);
      }
      
      protected function handleClick(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         param1.stopImmediatePropagation();
         Menu.hide();
         if(Boolean(this.linkEvent) && this.linkEvent.text == "showInfo")
         {
            this.linkEvent = null;
            _loc2_ = this.mingZiValue.localToGlobal(new Point(this.mingZiValue.x,this.mingZiValue.y));
            _loc3_ = uint(MainData.getInstance().userData.uid);
            if(this._data.uid != _loc3_)
            {
               AppFacade.instance.sendNotification(ArenaConst.ARENA_SHOW_PLAYER_MENU,{
                  "uid":this._data.uid,
                  "position":_loc2_
               });
            }
         }
      }
      
      public function reset() : void
      {
         this.mingZiValue.removeEventListener(MouseEvent.CLICK,this.handleClick);
         this.mingCiValue.text = "";
         this.mingZiValue.text = "";
         this.mingZiValue.htmlText = "";
         this.dengjiValue.text = "";
      }
      
      public function get data() : ArenaTopItemModel
      {
         return this._data;
      }
      
      public function set data(param1:ArenaTopItemModel) : void
      {
         var _loc2_:Boolean = false;
         this._data = param1;
         if(this.data != null)
         {
            this.mingCiValue.text = this.data.position;
            this.mingZiValue.htmlText = HTMLForTextField.getHerfTag(this.data.name,"event:showInfo");
            this.mingZiValue.addEventListener(TextEvent.LINK,this.onClickName);
            this.dengjiValue.text = this.data.level;
            if(this.sexImg)
            {
               DisplayHelper.removeFromStage(this.sexImg);
            }
            _loc2_ = Boolean(RolesManager.instance.getSexIsMan(this.data.utid));
            if(_loc2_)
            {
               this.sexImg = UIManager.getUISkin("boy");
               this.sexImg.y = -4;
            }
            else
            {
               this.sexImg = UIManager.getUISkin("girl");
               this.sexImg.y = -6;
            }
            this.sexImg.x = 34;
            this.sexImg.width = 19;
            this.sexImg.height = 24;
            this.addChild(this.sexImg);
         }
      }
      
      protected function onClickName(param1:TextEvent) : void
      {
         this.linkEvent = param1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         Menu.hide();
         DisplayHelper.removeFromStage(this.sexImg);
      }
   }
}

