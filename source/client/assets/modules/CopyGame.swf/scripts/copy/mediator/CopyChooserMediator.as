package copy.mediator
{
   import copy.components.ChooseCopyComponent;
   import copy.config.CopyConfig;
   import copy.events.CopyEvent;
   import copy.proxy.CopyChooserProxy;
   import copy.view.ChooseCopyWindow;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.manager.ParaEvent;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.CopyChooserManager;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.copyList.CopySimpleList;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CopyChooserMediator extends PirateMediator
   {
      
      public static const NAME:String = "CopyChooserMediator";
      
      private var _ui:ChooseCopyWindow;
      
      private var _hideAutoAtt:Boolean = true;
      
      public function CopyChooserMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as ChooseCopyWindow;
         this._ui.showHander = this.showHander;
         this._ui.closeHander = this.closeHandler;
         this._ui.chooseCopyCompnent.addEventListener(ChooseCopyComponent.ENTER_COPY,this.onEnterCopy);
         this._ui.chooseCopyCompnent.addEventListener(CopyEvent.CHANGE_COPY,this.onChangeCopy);
         this._ui.chooseCopyCompnent.addEventListener(ChooseCopyComponent.NEXT_COPY_CHOOSER,this.onNextCopyChooser);
         this._ui.chooseCopyCompnent.addEventListener(ChooseCopyComponent.PREV_COPY_CHOOSER,this.onPrevCopyChooser);
         this._ui.addEventListener("EnterCopyByList",this.onEnterCopyByList);
         this._ui.copyListBtn.addEventListener(MouseEvent.CLICK,this.onCopyListShow);
      }
      
      protected function onEnterCopyByList(param1:ParaEvent) : void
      {
         this._ui.closeCopyList();
         var _loc2_:int = param1.para as int;
         if(_loc2_ == 0)
         {
            throw new Error("副本id不能为0");
         }
         sendNotification(NoticeConst.CS_ENTER_COPY,_loc2_);
      }
      
      protected function onCopyListShow(param1:MouseEvent) : void
      {
         if(this._ui.copyListVisible)
         {
            this._ui.closeCopyList();
         }
         else
         {
            this._ui.showCopyList();
         }
      }
      
      private function onPrevCopyChooser(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:CopyChooserProxy = facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         if(_loc2_.hasPrev())
         {
            _loc3_ = _loc2_.id;
            _loc4_ = CopyChooserManager.getCopiesByChooserID(--_loc3_);
            sendNotification(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,{
               "chooserID":_loc3_,
               "currentCopyID":_loc4_[0]
            });
         }
      }
      
      private function onNextCopyChooser(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:CopyChooserProxy = facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         if(_loc2_.hasNext())
         {
            _loc3_ = _loc2_.id;
            _loc4_ = CopyChooserManager.getCopiesByChooserID(++_loc3_);
            sendNotification(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,{
               "chooserID":_loc3_,
               "currentCopyID":_loc4_[0]
            });
         }
      }
      
      private function onChangeCopy(param1:CopyEvent) : void
      {
         CopyChooserProxy(facade.retrieveProxy(CopyChooserProxy.NAME)).choosercurrentCopyID = param1.copyID;
         var _loc2_:CopyChooserProxy = facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         this._ui.chooseCopyCompnent.setCopy(_loc2_.getCurrentCopy());
      }
      
      private function onEnterCopy(param1:Event) : void
      {
         var _loc2_:int = CopyChooserProxy(facade.retrieveProxy(CopyChooserProxy.NAME)).choosercurrentCopyID;
         if(_loc2_ == 0)
         {
            throw new Error("副本id不能为0");
         }
         sendNotification(NoticeConst.CS_ENTER_COPY,_loc2_);
      }
      
      private function showHander(param1:Object = null) : void
      {
         var proxy:CopyChooserProxy;
         var enterCopyChooser:Function = null;
         var data:Object = param1;
         enterCopyChooser = function():void
         {
            sendNotification(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,data);
         };
         this._ui.stage.addEventListener(MouseEvent.CLICK,this.onClick);
         proxy = facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
         proxy.currentTaskId = 0;
         if(Boolean(data) && data.hasOwnProperty("taskId"))
         {
            proxy.currentTaskId = int(data.taskId);
         }
         CopyConfig.copyType = CopyConfig.NORMAL;
         checkDataAvialable(enterCopyChooser);
         if(Boolean(data) && Boolean(data.hideAutoAtt))
         {
            this._hideAutoAtt = data.hideAutoAtt;
         }
         else
         {
            this._hideAutoAtt = false;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.target as DisplayObject;
         while(_loc2_.parent)
         {
            if(_loc2_ is CopySimpleList)
            {
               return;
            }
            _loc2_ = _loc2_.parent;
         }
         this._ui.closeCopyList();
      }
      
      private function closeHandler(param1:* = null) : void
      {
         this._ui.closeCopyList();
         this._ui.chooseCopyCompnent.removeChooserUIAssets();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:CopyChooserProxy = null;
         var _loc3_:MovieClip = null;
         var _loc4_:Button = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         switch(param1.getName())
         {
            case NoticeConst.SC_COPY_CHOOSER:
               _loc2_ = facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
               if(GuideManager.getInstance().isGuide(Step.CHOOSECOPY))
               {
                  _loc3_ = AssetManager.getMc("ButtonPlay_MC");
                  _loc3_.addEventListener(Event.EXIT_FRAME,this.onExitFrame);
                  this._ui.stage.mouseChildren = false;
                  _loc4_ = this._ui.chooseCopyCompnent.ui.continue_att_btn;
                  _loc4_.visible = false;
                  _loc5_ = _loc4_.x + _loc4_.width / 2;
                  _loc6_ = _loc4_.y + _loc4_.height / 2;
                  _loc3_.x = _loc5_;
                  _loc3_.y = _loc6_;
                  this._ui.chooseCopyCompnent.ui.addChild(_loc3_);
               }
               this._ui.chooseCopyCompnent.hideAutoAtt = this._hideAutoAtt;
               this._ui.chooseCopyCompnent.setCopy(_loc2_.getCurrentCopy());
               this._ui.chooseCopyCompnent.setArrowBtnEnable(_loc2_.hasPrev(),_loc2_.hasNext());
               this._ui.chooseCopyCompnent.setChooseMap(_loc2_.id,_loc2_.autoEnter);
               this._ui.chooseCopyCompnent.setProgress(_loc2_.getCurrentCopyChooserProgress());
         }
      }
      
      private function onExitFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
            _loc2_.removeEventListener(Event.EXIT_FRAME,this.onExitFrame);
            sendNotification(NoticeConst.GUIDE_OPENWINDOW,[15,false]);
            this._ui.stage.mouseChildren = true;
            this._ui.chooseCopyCompnent.ui.continue_att_btn.visible = true;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_COPY_CHOOSER];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().copyData];
      }
   }
}

