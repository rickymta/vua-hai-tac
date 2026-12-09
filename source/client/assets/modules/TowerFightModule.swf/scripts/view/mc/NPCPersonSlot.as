package view.mc
{
   import flash.display.Bitmap;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlotItem;
   import util.DisplayHelper;
   
   public class NPCPersonSlot extends UISprite implements ICanDragable
   {
      
      public static const STARTDRAG:String = "startDrag";
      
      public static const STOPDRAG:String = "stopDrag";
      
      protected var _slotbg:UISkin;
      
      protected var _itemSp:Icon;
      
      protected var overbg:UISkin;
      
      protected var selectedbg:UISkin;
      
      private var _enable:Boolean;
      
      private var _hero:HeroData;
      
      private var _type:String = "FORMATION_TOWER_FIGHT_NPC";
      
      private var _receiveDrag:Boolean = true;
      
      private var _showOverBg:Boolean;
      
      private var _showInfo:Boolean;
      
      private var dragable:Boolean;
      
      private var _selectedIcon:UISkin;
      
      public function NPCPersonSlot(param1:UISkin = null)
      {
         super();
         buttonMode = true;
         this._slotbg = param1 ? param1 : UIManager.getUISkin("group_bg");
         this._slotbg.setSize(70,70);
         addChild(this._slotbg);
         this.overbg = UIManager.getUISkin("focus_general");
         this.overbg.setSize(70,70);
         this.overbg.visible = false;
         addChild(this.overbg);
         this._showOverBg = true;
         this.selectedbg = UIManager.getUISkin("group_bg");
         this.selectedbg.x = -4;
         this.selectedbg.y = -4;
         this.selectedbg.setSize(70,70);
         this._itemSp = new Icon();
         this._itemSp.setMask(70,70);
         addChild(this._itemSp);
         this._selectedIcon = UIManager.getUISkin("bj_2");
         this._selectedIcon.x = 30;
         this.doubleClickEnabled = this._itemSp.doubleClickEnabled = true;
      }
      
      public function showSelectedIcon() : void
      {
         if(this._selectedIcon.parent)
         {
            this._selectedIcon.parent.setChildIndex(this._selectedIcon,this._selectedIcon.parent.numChildren - 1);
         }
         else
         {
            this.addChild(this._selectedIcon);
         }
      }
      
      public function hideSelectedIcon() : void
      {
         DisplayHelper.removeFromStage(this._selectedIcon);
      }
      
      public function set enable(param1:Boolean) : void
      {
         this._enable = param1;
      }
      
      public function set showOverBg(param1:Boolean) : void
      {
         this._showOverBg = param1;
      }
      
      protected function rollHandler(param1:MouseEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:String = null;
         if(!this._hero)
         {
            return;
         }
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               _loc2_ = uint(HeroDataUtil.indexHeroNameColor(this._hero.htid));
               _loc3_ = MessageReceive.parseColor(_loc2_);
               !this._showInfo && setToolTip("<font color=\'" + _loc3_ + "\'>Lv." + this._hero.level + this._hero.name + "</font>",UISprite.RIGHT_MIDDLE);
               this._showOverBg && (this.overbg.visible = true);
               this._showInfo && HeroInfoMCOfTowerFight.setContent(this._hero as HeroDetailData);
               this._showInfo && HeroInfoMCOfTowerFight.show(this.localToGlobal(new Point(this.width,0)),this.width);
               break;
            case MouseEvent.ROLL_OUT:
               this._showInfo && HeroInfoMCOfTowerFight.hide();
               this._showOverBg && (this.overbg.visible = false);
         }
      }
      
      public function setItem(param1:HeroData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         this._receiveDrag = param3;
         this.dragable = param2;
         this._showInfo = param4;
         if(param1 != null)
         {
            this._hero = param1;
            this._itemSp.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgByString(param1.htid.toString())));
            if(param2)
            {
               addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            }
            else
            {
               removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            }
            addEventListener(MouseEvent.ROLL_OVER,this.rollHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollHandler);
            addEventListener(MouseEvent.DOUBLE_CLICK,this.doubleClickHandler);
            !this._showInfo && setToolTip("Lv." + this._hero.level + this._hero.name,UISprite.RIGHT_MIDDLE);
            this._showInfo && unSetToolTip();
         }
         else
         {
            removeEventListener(MouseEvent.DOUBLE_CLICK,this.doubleClickHandler);
         }
      }
      
      private function doubleClickHandler(param1:MouseEvent) : void
      {
         this._hero && dispatchEvent(new DataEvent("underHeroFormation",true,false,this._hero.hid.toString()));
      }
      
      public function clearInfo() : void
      {
         this._itemSp.clear();
         this._hero = null;
         unSetToolTip();
         this._showInfo && HeroInfoMCOfTowerFight.hide();
         this._showOverBg && (this.overbg.visible = false);
         hasEventListener(MouseEvent.MOUSE_DOWN) && removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      private function down_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
         this.dragable && addEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         addEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
      }
      
      private function move_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!param1.buttonDown)
         {
            removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
            this.dragable && addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            return;
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         removeEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
         if(!this.dragable)
         {
            return;
         }
         this.addFilters();
         if(this._itemSp.numChildren < 2)
         {
            return;
         }
         var _loc2_:DragSprite = this.createDragSp();
         DragManager.dragBase.addChild(_loc2_);
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.startDrag(_loc2_);
         dispatchEvent(new Event(STARTDRAG));
      }
      
      private function up_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         removeEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
         this.dragable && addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      protected function setDefaultOverHandler() : void
      {
      }
      
      protected function setDefaultDropHandler() : void
      {
      }
      
      private function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = new Bitmap(Bitmap(this._itemSp.getChildAt(1)).bitmapData.clone());
         _loc1_.sourceSp = this;
         _loc1_.data = this._type;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _loc1_.addChild(_loc2_);
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
      
      override public function get width() : Number
      {
         return this._slotbg.width;
      }
      
      override public function get height() : Number
      {
         return this._slotbg.height;
      }
      
      public function dragOver() : void
      {
         this.removeFilters();
         dispatchEvent(new Event(STOPDRAG));
         addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      private function addFilters() : void
      {
         this._itemSp.filters = [FilterLib.enbaleFilter];
      }
      
      private function removeFilters() : void
      {
         this._itemSp.filters = [];
      }
      
      public function getData() : Object
      {
         return new PersonSlotItem(this._type,this._hero);
      }
      
      override public function set filters(param1:Array) : void
      {
         super.filters = [];
         if(param1[0] == null)
         {
            this.selectedbg.parent && removeChild(this.selectedbg);
         }
         else if(param1[0] == FilterLib.glow_inner_0xFF9900)
         {
            this.selectedbg.parent || addChild(this.selectedbg);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this._selectedIcon)
         {
            this._selectedIcon = null;
         }
      }
      
      public function get hero() : HeroData
      {
         return this._hero;
      }
   }
}

