package scratch.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class ScratchLookRewardWin extends PopUpWindow
   {
      
      public static const NAME:String = "ScratchLookRewardWin";
      
      private var tab:TabPane;
      
      private var itemArr:Array = [];
      
      private var _prizeBox:UIBox;
      
      private var SLOT_NUM_MAX:int = 5;
      
      private var scrollPane:ScrollPane;
      
      public function ScratchLookRewardWin()
      {
         super(320,310);
         this.initXml();
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane(["欢乐刮卡","惊喜刮卡","至尊刮卡"],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 50;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 3;
         _loc1_.y = this.tab.y - 25;
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 300;
         _loc2_.height = 230;
         _loc2_.y = 60;
         _loc2_.x = 10;
         addChild(_loc2_);
         this.scrollPane = new ScrollPane(300,210);
         this.scrollPane.x = 5;
         this.scrollPane.y = 70;
         addChild(this.scrollPane);
         var _loc3_:Sprite = new Sprite();
         _loc3_.x = 20;
         _loc3_.y = 5;
         this.scrollPane.addToPane(_loc3_);
         this._prizeBox = new UIBox();
         this._prizeBox.x = 0;
         this._prizeBox.y = 3;
         this._prizeBox.lineMaxChildrenNumber = this.SLOT_NUM_MAX;
         this._prizeBox.rowSpace = 3;
         _loc3_.addChild(this._prizeBox);
         this.initItemIcon(this.getItemArr(0));
      }
      
      private function initXml() : void
      {
         var _loc1_:int = this.getAciTimeId(XmlManager.ScratchXml);
         var _loc2_:XML = XmlManager.ScratchXml.Scratch[_loc1_];
         var _loc3_:String = _loc2_.@dropitems;
         this.itemArr = _loc3_.split(",");
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         while(this._prizeBox.numChildren)
         {
            this._prizeBox.removeChildAt(0);
         }
         if(this.tab.selectedIndex == 0)
         {
            this.initItemIcon(this.getItemArr(0));
         }
         else if(this.tab.selectedIndex == 1)
         {
            this.initItemIcon(this.getItemArr(1));
         }
         else
         {
            this.initItemIcon(this.getItemArr(2));
         }
      }
      
      private function initItemIcon(param1:Array) : void
      {
         var _loc3_:Slot = null;
         var _loc4_:int = 0;
         var _loc5_:SlotTemplete = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new Slot();
            _loc4_ = int(param1[_loc2_]);
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc4_;
            _loc3_.setItem(_loc5_,false,false,false,false);
            this._prizeBox.addChild(_loc3_);
            _loc2_++;
         }
      }
      
      private function getItemArr(param1:int) : Array
      {
         var _loc2_:Array = [];
         return this.itemArr[param1].split("|");
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime)));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime)));
            _loc7_ = Number(TimeManager.getInstance().getTime());
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function get posHeight() : Number
      {
         return 300;
      }
   }
}

