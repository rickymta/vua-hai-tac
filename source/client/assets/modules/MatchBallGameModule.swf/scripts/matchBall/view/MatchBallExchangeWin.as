package matchBall.view
{
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import matchBall.mediator.MatchBallExchangeMediator;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MatchBallExchangeWin extends PopUpWindow
   {
      
      private var scrollPane:ScrollPane;
      
      private var exchangeBox:UIBox;
      
      private var MAX_NUM_SHOW:int = 3;
      
      private var group_bg:UISkin;
      
      public var exchangeScore:int;
      
      private var btn_page:PageNavigator;
      
      private var MAXPAGENUM:int = 9;
      
      public var elementNumCont:ElementNumContent;
      
      public function MatchBallExchangeWin()
      {
         super(605,355);
         setTitleImageData(AssetManager.getImgData("elementExchangeTitle"),-10);
         this.initComp();
         this.initCompItem();
      }
      
      private function initComp() : void
      {
         this.group_bg = UIManager.getUISkin("group_bg");
         this.group_bg.width = 588;
         this.group_bg.height = 300;
         this.group_bg.x = 8;
         this.group_bg.y = 35;
         addChild(this.group_bg);
         this.exchangeBox = new UIBox();
         this.exchangeBox.x = 20;
         this.exchangeBox.y = 50;
         this.exchangeBox.rowSpace = 5;
         this.exchangeBox.lineSpace = 0;
         this.exchangeBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
         addChild(this.exchangeBox);
         this.btn_page = addChild(new PageNavigator()) as PageNavigator;
         this.btn_page.x = 250;
         this.btn_page.y = 300;
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         var _loc1_:int = int(XmlManager.elementExchangeXml.children().length());
         if(_loc1_ < this.MAXPAGENUM)
         {
            this.MAXPAGENUM = _loc1_;
         }
         this.btn_page.init(1,Math.ceil(_loc1_ / this.MAXPAGENUM));
         this.elementNumCont = new ElementNumContent(170);
         this.elementNumCont.title = Globalization.getString("elementSys.2");
         this.elementNumCont.x = 20;
         this.elementNumCont.y = 305;
         AppFacade.instance.registerMediator(new MatchBallExchangeMediator(this));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.initCompItem();
      }
      
      public function removeItem() : void
      {
         if(this.exchangeBox)
         {
            while(this.exchangeBox.numChildren)
            {
               this.exchangeBox.removeChildAt(0);
            }
         }
      }
      
      public function initCompItem() : void
      {
         var i:int;
         var curMax:int = 0;
         var curi:int = 0;
         var curXml:XMLList = null;
         var curObj:Object = null;
         var unionItem:ExchangeCompItem = null;
         var childLen:int = int(XmlManager.elementExchangeXml.children().length());
         this.removeItem();
         curMax = this.btn_page.currentPage * this.MAXPAGENUM;
         if(childLen < curMax)
         {
            curMax = childLen;
         }
         i = (this.btn_page.currentPage - 1) * this.MAXPAGENUM;
         while(i < curMax)
         {
            curi = i + 1;
            curXml = XmlManager.elementExchangeXml.children().(@id == curi);
            curObj = new Object();
            curObj.itemid = int(curXml.@aimItem);
            curObj.cost = int(curXml.@needScore);
            curObj.index = curi;
            unionItem = new ExchangeCompItem();
            unionItem.setInfo(curObj);
            this.exchangeBox.addChild(unionItem);
            i++;
         }
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(MatchBallExchangeMediator.NAME);
         super.dispose();
      }
   }
}

