package control
{
   import control.IInterface.IDisposeAbleOfTW;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.ui.uiloader.UIloader;
   import manager.ConfigerManagerOfTW;
   import manager.SourceManagerOfTW;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.DataLoader;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class PreLoaderOfTW extends EventDispatcher implements IDisposeAbleOfTW
   {
      
      private var _batllePath:String = "battle/";
      
      private var _teamWarPath:String = "teamWar/";
      
      private var _xmlPath:String = "xmls/";
      
      private var _loadFileNamesList:Array = [this._batllePath + "animationTW.swf",this._batllePath + "A001_small.swf",this._batllePath + "A007_small.swf",this._batllePath + "teamWarBuff.swf",this._batllePath + "heffect_3_small.swf",this._teamWarPath + "teamWarWinAnimation.swf"];
      
      private var _uiLoader:UIloader;
      
      private var _dataLoader:DataLoader;
      
      private var _completeCallBack:Function;
      
      private var _errorCallBack:Function;
      
      private var _disposeed:Boolean;
      
      public function PreLoaderOfTW()
      {
         super();
      }
      
      public function start(param1:Function, param2:Function) : void
      {
         this._disposeed = false;
         this._completeCallBack = param1;
         this._errorCallBack = param2;
         this._loadFileNamesList.push(UrlManager.getBattleBackGroundImgUrl("teamWar.jpg"));
         if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
         {
            this._loadFileNamesList.push(this._xmlPath + "heroes.xml");
            this._uiLoader = new UIloader(this.onLoadUIComplete);
            SourceManagerOfTW.instance.toplayer.addChild(this._uiLoader);
            this._uiLoader.start();
         }
         else
         {
            this.onLoadUIComplete();
         }
      }
      
      private function onLoadUIComplete() : void
      {
         DisplayHelper.removeFromStage(this._uiLoader as DisplayObject);
         if(!this._disposeed)
         {
            this._dataLoader = Core.dataLib;
            this._dataLoader.load(this._loadFileNamesList,this.onRequireSourceLoadComplete,this.onLoading,null,0,this.onRequireSourceLoadError);
         }
      }
      
      private function onLoading() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[this._dataLoader.proPercent,Globalization.getString("battle.55")]);
      }
      
      private function onRequireSourceLoadComplete() : void
      {
         if(!this._disposeed)
         {
            SourceManagerOfTW.instance.backGround = this._dataLoader.getImg(UrlManager.getBattleBackGroundImgUrl("teamWar.jpg"));
            ConfigerManagerOfTW.instance.buff = XmlManager.buffer;
            ConfigerManagerOfTW.instance.skill = XmlManager.skill;
            ConfigerManagerOfTW.instance.roleMoedel = XmlManager.roleModelConfig;
            ConfigerManagerOfTW.instance.backGroundImage = XmlManager.battleBackGround;
            if(this._completeCallBack != null)
            {
               this._completeCallBack();
            }
         }
      }
      
      private function onRequireSourceLoadError() : void
      {
         if(!this._disposeed)
         {
            PopUpCenter.alertWin("加载资源失败");
            if(this._errorCallBack != null)
            {
               this._errorCallBack();
            }
         }
      }
      
      public function dispose() : void
      {
         this._disposeed = true;
         if(this._dataLoader)
         {
            this._dataLoader = null;
         }
         this._completeCallBack = null;
         this._errorCallBack = null;
      }
      
      protected function addLoader() : void
      {
      }
      
      protected function removeLoader() : void
      {
      }
      
      private function onLoadXMLErrror() : void
      {
      }
      
      private function onLoadComplete() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.LOAD_COMPLETET));
      }
      
      private function onLoadError() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.LOAD_ERROR));
      }
   }
}

