package game.modules.mainUI.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.town.MapId;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.list.List;
   import mmo.ui.event.ListEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CountList extends UISprite
   {
      
      public static var ins:CountList = new CountList();
      
      private var list:List;
      
      private var bg:UISkin;
      
      private var items:Array;
      
      private var panel:UISprite;
      
      public function CountList()
      {
         super();
         this.panel = new UISprite();
         addChild(this.panel);
         this.bg = UIManager.getUISkin("arrow_bg");
         this.panel.addChild(this.bg);
         this.panel.x = int(this.bg.width / -2);
         this.list = new List(76,20,null,5);
         this.list.x = 5;
         this.panel.addChild(this.list);
         this.list.y = 24;
         this.items = [{
            "lbl":Globalization.getString("ui.25"),
            "id":0
         },{
            "lbl":StringUtil.substitute(Globalization.getString("ui.26"),30),
            "id":1
         },{
            "lbl":StringUtil.substitute(Globalization.getString("ui.26"),60),
            "id":2
         },{
            "lbl":StringUtil.substitute(Globalization.getString("ui.26"),100),
            "id":3
         },{
            "lbl":Globalization.getString("ui.27"),
            "id":4
         }];
         var _loc1_:UISkin = UIManager.getUISkin("selected_general");
         var _loc2_:UISkin = UIManager.getUISkin("focus_general");
         this.list.setselectedImg(_loc1_);
         this.list.setfoucedImg(_loc2_);
         _loc1_.y = -4;
         _loc1_.height = 28;
         _loc1_.width = 78;
         _loc2_.height = 21;
         _loc2_.x = 3;
         _loc2_.width = 72;
         this.bg.height = (22 + 5) * this.items.length + this.list.y - 4;
         this.list.addEventListener(ListEvent.selected_Change,this.listEvent);
         this.addEventListener(MouseEvent.CLICK,this.mouseClick);
      }
      
      private function mouseClick(param1:Event) : void
      {
         param1.stopPropagation();
         AppFacade.instance.sendNotification(NoticeConst.CS_USER_SETVISIBLECOUNT,this.list.selectedData.id);
         this.hide();
      }
      
      private function listEvent(param1:Event) : void
      {
         this.list.selectedData;
      }
      
      public function show() : void
      {
         var _loc1_:int = -100;
         var _loc2_:int = 0;
         while(_loc2_ < this.items.length)
         {
            if(this.items[_loc2_].id == MapId.showHeroCount)
            {
               _loc1_ = _loc2_;
               break;
            }
            _loc2_++;
         }
         if(_loc1_ >= 0)
         {
            this.list.removeEventListener(ListEvent.selected_Change,this.listEvent);
            this.list.bind(this.items,new ClassFactory(CountItem));
            this.list.selectedIndex = _loc1_;
            this.initEvent();
            this.list.addEventListener(ListEvent.selected_Change,this.listEvent);
         }
         else
         {
            this.hide();
         }
      }
      
      private function initEvent() : void
      {
         Core.stg.addEventListener(MouseEvent.CLICK,this.linstenerClick);
      }
      
      private function removeEvent() : void
      {
         Core.stg.removeEventListener(MouseEvent.CLICK,this.linstenerClick);
      }
      
      private function linstenerClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function hide() : void
      {
         this.removeEvent();
         this.parent && this.parent.removeChild(this);
      }
   }
}

