package GatherWord.view
{
   import GatherWord.mediator.GatherWordMediator;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   
   public class GatherWordWindow extends PopUpWindow
   {
      
      public static const lineNum:int = 6;
      
      public static const rowNum:int = 1;
      
      public var gatherState:GatherStateWin;
      
      public var gatherExpiry:GatherExpiryWin;
      
      private var tabsBox:UISprite;
      
      private var gps:Array;
      
      private var setectType:String = "";
      
      public function GatherWordWindow()
      {
         super(966,660,UIManager.getUISkin("gatherWordWin1"));
         this.closeBtn.setSize(40,21);
         this.closeBtn.x = 894;
         this.closeBtn.y = 9;
         this.gatherState = new GatherStateWin();
         this.addChild(this.gatherState);
         this.gatherState.x = 342;
         this.gatherState.y = 46;
         this.gatherExpiry = new GatherExpiryWin();
         this.gatherExpiry.x = 480;
         this.gatherExpiry.y = 230;
         this.addChild(this.gatherExpiry);
         this.tabsBox = new UISprite();
         this.tabsBox.x = 346;
         this.tabsBox.y = 237;
         this.addChild(this.tabsBox);
         this.gps = this.getTabs();
         var _loc1_:int = int(this.gps.length);
         this.initTabs();
         var _loc2_:DisplayObject = this.tabsBox.getChildByName("0");
         _loc2_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         AppFacade.instance.registerMediator(new GatherWordMediator(this));
      }
      
      private function initTabs() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:TabButton = null;
         var _loc3_:String = Guid.getUID();
         this.tabsBox.clearAllChild(this.tabsBox);
         _loc4_ = 0;
         while(_loc4_ < this.gps.length)
         {
            if(!this.gps[_loc4_])
            {
               break;
            }
            _loc1_ = this.gps[_loc4_];
            _loc2_ = new GatherWordTab(_loc1_,UIManager.getMultiUISkin("gatherTab"),_loc3_,this.isHot(_loc4_ + 1));
            _loc2_.offsetY = 3;
            _loc2_.y = _loc4_ * 32;
            _loc2_.normalTextFormat = _loc2_.checkTextFormat = TextFormatLib.format_0xffed89_14px;
            _loc2_.name = _loc4_ + "";
            if(this.setectType == _loc4_ + "")
            {
               _loc2_.isCheck = true;
            }
            this.tabsBox.addChild(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.clickTabHandler);
            _loc4_++;
         }
      }
      
      private function clickTabHandler(param1:MouseEvent) : void
      {
         var _loc2_:XMLList = null;
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:MouseEvent = param1;
         if(this.setectType == _loc5_.currentTarget.name)
         {
            return;
         }
         this.setectType = _loc5_.currentTarget.name;
         this.gatherExpiry.updateData(XmlManager.collectionWordXml.children()[0].attribute("Reward_" + (int(this.setectType) + 1)),1);
      }
      
      public function refreshUI() : void
      {
         this.gatherExpiry.updateData(XmlManager.collectionWordXml.children()[0].attribute("Reward_" + (int(this.setectType) + 1)),this.gatherExpiry.getCurrentPage());
      }
      
      private function getTabs() : Array
      {
         var _loc1_:String = XmlManager.collectionWordXml.children()[0].@Reward_tab;
         var _loc2_:Array = [];
         var _loc3_:Array = _loc1_.split("|");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_.push(_loc3_[_loc5_]);
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function isHot(param1:int) : Boolean
      {
         var _loc2_:String = XmlManager.collectionWordXml.children()[0].@hot;
         return _loc2_.split(",").indexOf(param1.toString()) != -1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GatherWordMediator.NAME);
      }
      
      override public function get width() : Number
      {
         return 966 + 276 / 2;
      }
      
      override public function get height() : Number
      {
         return 660;
      }
   }
}

