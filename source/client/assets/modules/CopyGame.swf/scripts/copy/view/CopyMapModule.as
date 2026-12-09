package copy.view
{
   import copy.mediator.CopyMapMediator;
   import copy.proxy.CopyInfoProxy;
   import copy.ui.CopyNavigator;
   import flash.utils.setTimeout;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   import mmo.ui.control.copyList.CopySimpleList;
   
   public class CopyMapModule extends AbstractCopyMapModule
   {
      
      private var _navigator:CopyNavigator;
      
      private var copyList:CopySimpleList;
      
      private var _type:String;
      
      public function CopyMapModule()
      {
         super();
         AppFacade.instance.registerMediator(new CopyMapMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:int = int(param1.copyID);
         this._type = CopyManager.getCopy(_loc2_).type;
         super.show(param1);
      }
      
      override protected function setNavigatorCoordinate() : void
      {
         super.setNavigatorCoordinate();
         this._navigator.copyNameBTN.x = (stage.stageWidth - this._navigator.copyNameBTN.width >> 1) - 120;
         this._navigator.copyNameBTN.y = stage.stageHeight - 30;
         this._navigator.btn_next.x = this._navigator.copyNameBTN.x + 27 + this._navigator.copyNameBTN.width - this._navigator.btn_next.width;
         this._navigator.btn_next.y = stage.stageHeight - 28;
         this._navigator.btn_prev.x = this._navigator.copyNameBTN.x - 27;
         this._navigator.btn_prev.y = stage.stageHeight - 28;
      }
      
      public function get ifCopylistOpen() : Boolean
      {
         return this.copyList != null;
      }
      
      override public function get navigator() : Object
      {
         return this._navigator;
      }
      
      override public function close() : void
      {
         super.close();
         this.closeCopyList();
      }
      
      public function closeCopyList() : void
      {
         if(this.copyList)
         {
            this.copyList.parent.removeChild(this.copyList);
            this.copyList = null;
         }
      }
      
      public function showCopyList() : void
      {
         setTimeout(this.doShowCopyList,50);
      }
      
      private function doShowCopyList() : void
      {
         this.closeCopyList();
         var _loc1_:CopyInfoProxy = AppFacade.instance.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
         addChild(this.copyList = new CopySimpleList(true,_loc1_.currentCopyID,false));
         this.initCopyListPosision();
      }
      
      public function initCopyListPosision() : void
      {
         if(!this.copyList)
         {
            return;
         }
         this.copyList.x = this._navigator.copyNameBTN.x;
         this.copyList.y = this._navigator.copyNameBTN.y - 25 * 6 + this.copyList.lessThanFullHeight();
      }
      
      override protected function initNavigator() : void
      {
         this._navigator = new CopyNavigator();
         addChild(this._navigator);
         this._navigator.btn_next.visible = false;
         this._navigator.btn_prev.visible = false;
      }
      
      override public function get map() : AbstractCopyMap
      {
         return _map = _map || new CopyMap();
      }
      
      override protected function getCopyPassModel() : AbstractCopyPassModel
      {
         return new CopyPassModel();
      }
   }
}

