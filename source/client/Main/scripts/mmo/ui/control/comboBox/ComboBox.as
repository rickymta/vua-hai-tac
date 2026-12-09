package mmo.ui.control.comboBox
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.list.List;
   import mmo.ui.event.ComboBoxEvent;
   import mmo.ui.event.ListEvent;
   
   public class ComboBox extends UISprite
   {
      
      private var bg:UISkin;
      
      private var textBtn:TextButton;
      
      private var dropBtn:ImgButton;
      
      private var list:List;
      
      public var value:Object;
      
      private var labelField:String;
      
      private var maxRow:int;
      
      private var listBg:UISkin;
      
      public function ComboBox(param1:int = 150, param2:Array = null, param3:String = "lbl", param4:int = 6)
      {
         super();
         this.maxRow = param4;
         this.labelField = param3;
         this.bg = UIManager.getUISkin("pane_normal");
         this.bg.setSize(param1,20);
         this.addChild(this.bg);
         this.dropBtn = new ImgButton(UIManager.getMultiUISkin("btn_cbx"));
         this.dropBtn.y = this.bg.height - this.dropBtn.height >> 1;
         this.dropBtn.x = this.width - this.dropBtn.width - 4;
         this.dropBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(this.dropBtn);
         this.textBtn = new TextButton("",param1 - this.dropBtn.width - 12,null,null,15658751,16777215,16777215);
         this.textBtn.x = 5;
         this.textBtn.y = 0;
         this.textBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(this.textBtn);
         var _loc5_:ClassFactory = new ClassFactory(CmbRender);
         _loc5_.properties = {"labelField":this.labelField};
         this.list = new List(param1,20,_loc5_);
         this.list.visible = false;
         this.listBg = UIManager.getUISkin("pane_normal");
         this.list.showBg(this.listBg,param1,20 * param4);
         this.list.showScroll(20 * param4);
         this.list.addEventListener(ListEvent.selected_Change,this.onSelected);
         param2 && this.bind(param2);
         this.addEventListener(Event.REMOVED_FROM_STAGE,this.removeEvent);
         this.addEventListener(MouseEvent.CLICK,this.stopEvent);
         this.list.addEventListener(MouseEvent.CLICK,this.stopEvent);
      }
      
      private function updateHeight() : void
      {
         var _loc1_:int = 0;
         if(this.list.itemCount() > this.maxRow)
         {
            _loc1_ = this.maxRow * 20;
         }
         else
         {
            _loc1_ = this.list.itemCount() * 20;
         }
         if(this.listBg.height == _loc1_)
         {
            return;
         }
         this.listBg.setSize(this.bg.width,_loc1_);
         this.list.showScroll(_loc1_);
      }
      
      override public function dispose() : void
      {
         this.removeEvent(null);
         super.dispose();
         this.list.parent && this.list.parent.removeChild(this.list);
         this.list.dispose();
      }
      
      private function stopEvent(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function initEvent() : void
      {
         this.stage && this.stage.addEventListener(MouseEvent.CLICK,this.linstenerClick);
      }
      
      private function removeEvent(param1:Event) : void
      {
         this.stage && this.stage.removeEventListener(MouseEvent.CLICK,this.linstenerClick);
      }
      
      private function linstenerClick(param1:MouseEvent) : void
      {
         this.list.visible = false;
      }
      
      private function initPos() : void
      {
         this.list.x = this.x;
         this.list.y = this.y + this.bg.height + 1;
      }
      
      private function onClick(param1:Event) : void
      {
         this.parent.addChild(this.list);
         this.list.visible = !this.list.visible;
         if(this.list.visible)
         {
            this.initEvent();
            this.initPos();
         }
         else
         {
            this.removeEvent(null);
         }
      }
      
      private function onSelected(param1:Event) : void
      {
         var _loc2_:Object = this.list.selectedData;
         this.textBtn.setText(_loc2_[this.labelField]);
         this.list.visible = false;
         this.dispatchEvent(new Event(ComboBoxEvent.Item_Selected));
      }
      
      public function set selectedIndex(param1:int) : void
      {
         this.list.selectedIndex = param1;
      }
      
      public function get selectedIndex() : int
      {
         return this.list.selectedIndex;
      }
      
      public function get selectedData() : Object
      {
         return this.list.selectedData;
      }
      
      public function bind(param1:Array) : void
      {
         this.list.bind(param1);
         this.list.selectedIndex = 0;
         this.updateHeight();
      }
   }
}

