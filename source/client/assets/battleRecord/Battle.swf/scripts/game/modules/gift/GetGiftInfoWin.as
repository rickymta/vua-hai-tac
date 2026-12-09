package game.modules.gift
{
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.gift.mediator.GetGiftMediator;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GetGiftInfoWin extends PopUpWindow
   {
      
      public var container:UIBox;
      
      public var txt_desc:Label;
      
      public var btn_page:PageNavigator;
      
      public var btn_receive:Button;
      
      private var maxNum:int;
      
      private var prize:XML;
      
      public function GetGiftInfoWin()
      {
         super(378,406);
         pane.x += 8;
         pane.y += 10;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(348,256);
         pane.addChild(_loc1_);
         this.container = new UIBox();
         this.container.leftSpace = 18;
         this.container.topSpace = 14;
         this.container.lineMaxChildrenNumber = 2;
         this.container.rowMaxChildrenNumber = 3;
         this.container.lineSpace = 10;
         this.container.rowSpace = 10;
         pane.addChild(this.container);
         this.btn_page = new PageNavigator();
         this.btn_page.init(1,1);
         this.btn_page.x = 120;
         this.btn_page.y = 226;
         pane.addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(348,48);
         _loc1_.y = 262;
         pane.addChild(_loc1_);
         this.txt_desc = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_desc.wordWrap = true;
         this.txt_desc.multiline = true;
         this.txt_desc.y = 264;
         this.txt_desc.width = 344;
         pane.addChild(this.txt_desc);
         this.btn_receive = new Button(Globalization.getString("sign.13"),TextFormatLib.format_0xFFB932_12px,80);
         this.btn_receive.y = 316;
         this.btn_receive.x = 136;
         this.btn_receive.enabled = false;
         pane.addChild(this.btn_receive);
         AppFacade.instance.registerMediator(new GetGiftMediator(this));
      }
      
      public function setData(param1:int, param2:XML, param3:Boolean) : void
      {
         this.btn_receive.enabled = param3;
         this.maxNum = param1;
         this.prize = param2;
         this.btn_page.init(1,Math.ceil(param1 / 6));
         this.btn_page.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:GiftSlot = null;
         var _loc6_:int = 0;
         var _loc2_:int = (param1.currentPage - 1) * 6;
         var _loc3_:int = param1.currentPage * 6;
         var _loc4_:int = MainData.getInstance().groupData.roleModle.level;
         this.container.clearAllChild(this.container);
         while(_loc2_ < _loc3_)
         {
            if(_loc2_ < this.maxNum)
            {
               _loc5_ = new GiftSlot();
               _loc6_ = _loc2_ + 1;
               _loc5_.setData(this.prize.@id,_loc6_,_loc4_);
               this.container.addChild(_loc5_);
            }
            _loc2_++;
         }
      }
   }
}

