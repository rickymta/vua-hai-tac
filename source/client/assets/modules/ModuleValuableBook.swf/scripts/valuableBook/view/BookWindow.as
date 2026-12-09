package valuableBook.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import valuableBook.bookManager.BookManager;
   import valuableBook.mediator.BookMediator;
   import valuableBook.view.ui.BookDescUI;
   import valuableBook.view.ui.BookListUI;
   
   public class BookWindow extends PopUpWindow
   {
      
      private var _bookDescUI:BookDescUI;
      
      public var bookListUI:BookListUI;
      
      public var getPrizeCallBack:Function;
      
      public function BookWindow()
      {
         super(742,544);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_book").bitmapData);
         this.bookListUI = new BookListUI();
         this.bookListUI.x = 5;
         pane.addChild(this.bookListUI);
         this._bookDescUI = new BookDescUI();
         this._bookDescUI.x = 282;
         this._bookDescUI.y = 5;
         pane.addChild(this._bookDescUI);
         this.init();
         AppFacade.instance.registerMediator(new BookMediator(this));
      }
      
      private function init() : void
      {
         BookManager.initXmlData();
         this.bookListUI.selListFun = this.selListHandler;
         this._bookDescUI.getPrizeFun = this.getPrizeHandler;
      }
      
      public function setBookListData(param1:Array) : void
      {
         this.bookListUI.setBookList(param1);
         this._bookDescUI.setCurListData(this.bookListUI.selListId,this.bookListUI.selListIsFinish,this.bookListUI.selListHasItem);
         this._bookDescUI.updateNodeInfo(BookManager.getNodeInfoById(this.bookListUI.selListId));
      }
      
      public function initCheckBoxStatus(param1:Boolean) : void
      {
         this.bookListUI.checkBox.isCheck = param1 ? true : false;
      }
      
      public function setIsGetPrize(param1:Array) : void
      {
         this._bookDescUI.isGetPrizeArr = param1;
         this._bookDescUI.setAwardBtnStatus(this.bookListUI.selListId,this.bookListUI.selListIsFinish);
      }
      
      private function selListHandler(param1:int, param2:Boolean) : void
      {
         this._bookDescUI.setCurListData(this.bookListUI.selListId,this.bookListUI.selListIsFinish,this.bookListUI.selListHasItem);
         this._bookDescUI.updateNodeInfo(BookManager.getNodeInfoById(param1));
         this._bookDescUI.setAwardBtnStatus(param1,param2);
      }
      
      private function getPrizeHandler(param1:int, param2:Boolean, param3:Boolean) : void
      {
         this.getPrizeCallBack && this.getPrizeCallBack(param1,param2,param3);
      }
      
      override public function get posHeight() : Number
      {
         return 544;
      }
      
      override public function close() : void
      {
         super.close();
         this.bookListUI.removeListContainer();
         AppFacade.instance.removeMediator(BookMediator.NAME);
      }
      
      public function changeCheckBoxWhenCloseMainUi() : void
      {
         if(this.bookListUI.checkBox.isCheck)
         {
            this.bookListUI.checkBox.isCheck = false;
         }
      }
   }
}

