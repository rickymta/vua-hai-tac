package game.ui.uiloader
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.utils.Timer;
   import game.Environment;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.loading.view.ControlLoading;
   import game.modules.loading.view.LoadingWindow;
   import game.modules.statistics.Statistics;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleManager;
   import game.ui.loaderMediator.LoaderMediator;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.enum.TextLib;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UIloader extends UISprite
   {
      
      private var completeFn:Function;
      
      private var load:Loader;
      
      private var loadScene:MovieClip;
      
      private var timer:Timer;
      
      private var sprit:Sprite;
      
      private var loadList:Array;
      
      private var tipsXml:XML;
      
      private var lastByte:int = 0;
      
      private var currentByte:int = 0;
      
      private var lbs:String = "";
      
      private var isEnd:Boolean = false;
      
      private var reLoadingComplete:Function;
      
      public function UIloader(param1:Function)
      {
         super();
         this.completeFn = param1;
         this.load = new Loader();
         this.load.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadComplete);
         this.initUITextLib();
      }
      
      public function start(param1:XML = null) : void
      {
         Core.tipsXml = param1;
         this.tipsXml = param1;
         new LoadingWindow();
         new ControlLoading();
         this.loadList = XmlManager.getList().concat(UIManager.getFileList());
         this.load.load(new URLRequest(Config.mainAssetsPath + "swfs/init_loading.swf"));
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         this.sprit = new Sprite();
         stage.addEventListener(Event.RESIZE,this.onResizeHandler);
         var _loc2_:Class = this.load.contentLoaderInfo.applicationDomain.getDefinition("InitLoading") as Class;
         this.loadScene = new _loc2_();
         this.loadScene.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.sprit.graphics.beginFill(0);
         this.sprit.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
         this.sprit.graphics.endFill();
         this.addChild(this.sprit);
         this.loadScene.x = (this.stage.stageWidth - this.loadScene.width) / 2;
         this.loadScene.y = (this.stage.stageHeight - this.loadScene.height) / 2;
         this.addChild(this.loadScene);
         if(this.tipsXml != null)
         {
            this.loadScene.tip = this.tipsXml.tips[Math.random() * this.tipsXml.children().length() >> 0].@text;
         }
         Core.loadingScene = new _loc2_();
         var _loc3_:Class = this.load.contentLoaderInfo.applicationDomain.getDefinition("PanelLoading") as Class;
         Core.loadingPanel = new _loc3_();
         Core.controlLoading = new _loc3_();
         AppFacade.instance.registerMediator(new LoaderMediator(this));
         this.timer = new Timer(40,0);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         Core.dataLib.load(this.loadList,this.complete,this.progress,this.startLoad,0,this.onLoadError);
      }
      
      private function onResizeHandler(param1:Event) : void
      {
         this.sprit.graphics.clear();
         this.sprit.graphics.beginFill(0);
         this.sprit.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
         this.sprit.graphics.endFill();
         this.loadScene.x = (Core.stgW - this.loadScene.width) / 2;
         this.loadScene.y = (Core.stgH - this.loadScene.height) / 2;
      }
      
      private function removeTimer() : void
      {
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function onEnterFrameHandler(param1:Event) : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
         XmlManager.initXML();
         UIManager.initUIData();
         ModuleManager.instance.initModules(XmlManager.getXml("module"),this.completeFn);
         XmlManager.clearXml("module");
         Statistics.GameEvent(Statistics.FLASHLOADED);
      }
      
      private function complete() : void
      {
         this.lastByte = 0;
         this.timer.stop();
         this.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.10"),100);
         this.addEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
      }
      
      private function initUITextLib() : void
      {
         TextLib.text1 = Globalization.queding;
         TextLib.text2 = Globalization.quxiao;
         TextLib.text3 = Globalization.getString("Gl.180");
         TextLib.text4 = Globalization.getString("Gl.181");
         TextLib.text5 = Globalization.getString("Gl.182");
      }
      
      private function progress() : void
      {
         this.loadScene.render(Globalization.getString("loading.2") + this.lbs,Core.dataLib.proPercent);
      }
      
      private function startLoad() : void
      {
         this.timer.start();
      }
      
      private function onLoadError() : void
      {
         if(Environment.loadingParams.forumURL != null && Environment.loadingParams.forumURL != "" && Environment.loadingParams.forumURL != undefined)
         {
            this.loadScene.render(StringUtil.substitute(Globalization.getString("loading.4"),Environment.loadingParams.forumURL),Core.dataLib.proPercent);
         }
         else
         {
            this.loadScene.render(Globalization.getString("loading.3"),Core.dataLib.proPercent);
         }
         this.removeTimer();
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         navigateToURL(new URLRequest(param1.text),"_blank");
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         this.currentByte = Core.dataLib.nowBytes;
         this.lbs = Core.dataLib.proPercent + "% " + (this.currentByte - this.lastByte >> 0) / 40 + "kb/s";
         this.lastByte = this.currentByte;
         this.loadScene.render(Globalization.getString("loading.2") + this.lbs,Core.dataLib.proPercent);
      }
      
      public function removeLoading() : void
      {
         stage.removeEventListener(Event.RESIZE,this.onResizeHandler);
         this.removeChild(this.sprit);
         if(Boolean(this.loadScene) && this.loadScene.parent != null)
         {
            this.removeChild(this.loadScene);
         }
      }
      
      public function reLoading(param1:Array, param2:Function) : void
      {
         this.timer.start();
         this.isEnd = true;
         this.reLoadingComplete = param2;
         Core.dataLib.load(param1,this.endLoading,this.progress,this.startLoad,0,this.onLoadError);
      }
      
      private function endLoading() : void
      {
         this.removeTimer();
         this.reLoadingComplete();
      }
      
      public function setLoadingContext(param1:String, param2:int = 100) : void
      {
         this.loadScene.render(param1,param2);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         this.visible = param1;
      }
   }
}

