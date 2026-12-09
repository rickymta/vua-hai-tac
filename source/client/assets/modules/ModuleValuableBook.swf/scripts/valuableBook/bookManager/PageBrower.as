package valuableBook.bookManager
{
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   
   public class PageBrower extends UISprite
   {
      
      private var _preBtn:Button;
      
      private var _nextBtn:Button;
      
      public var pageChangeFun:Function;
      
      public var curPage:int = 0;
      
      public var maxPage:int;
      
      public function PageBrower()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this._preBtn = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this._nextBtn = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this._nextBtn.x = this._preBtn.width + 3;
         this.addChild(this._preBtn);
         this.addChild(this._nextBtn);
         this._preBtn.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._nextBtn.addEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this._preBtn:
               --this.curPage;
               break;
            case this._nextBtn:
               this.curPage += 1;
         }
         this.pageChangeFun && this.pageChangeFun();
      }
      
      public function setPageBtnStatus(param1:Array) : void
      {
         if(param1.length <= 1)
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._preBtn,MouseEvent.CLICK,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._nextBtn,MouseEvent.CLICK,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER);
            this._preBtn.filters = [FilterLib.enbaleFilter];
            this._nextBtn.filters = [FilterLib.enbaleFilter];
            return;
         }
         BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._preBtn);
         BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._nextBtn);
         this._preBtn.filters = [];
         this._nextBtn.filters = [];
         if(this.curPage == 0)
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._preBtn,MouseEvent.CLICK,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER);
            this._preBtn.filters = [FilterLib.enbaleFilter];
         }
         if(this.curPage == this.maxPage)
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._nextBtn,MouseEvent.CLICK,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER);
            this._nextBtn.filters = [FilterLib.enbaleFilter];
         }
      }
      
      override public function dispose() : void
      {
         this.pageChangeFun = null;
      }
   }
}

