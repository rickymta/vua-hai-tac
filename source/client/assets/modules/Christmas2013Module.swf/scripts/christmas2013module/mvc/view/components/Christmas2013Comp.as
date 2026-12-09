package christmas2013module.mvc.view.components
{
   import christmas2013module.mvc.controller.DataCommonReadyCommand;
   import christmas2013module.mvc.controller.StartupCommand;
   import christmas2013module.mvc.model.DataProxy;
   import christmas2013module.mvc.model.ServiceProxy;
   import christmas2013module.mvc.view.Christmas2013Mediator;
   import christmas2013module.mvc.view.utils.GL;
   import christmas2013module.mvc.view.utils.Texture;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class Christmas2013Comp extends PopUpWindow
   {
      
      public static const NAME:String = "christmas2013module.mvc.view.components.Christmas2013Comp";
      
      public static const BTN_EXPEND_A:String = "BTN_EXPEND_A";
      
      public static const BTN_EXPEND_B:String = "BTN_EXPEND_B";
      
      public static const BTN_BLESSING_SEND:String = "BTN_BLESSING_SEND";
      
      public static const BTN_BLESSING_VIEW:String = "BTN_BLESSING_VIEW";
      
      private var _facade:AppFacade;
      
      private var _tree:MovieClip;
      
      private var _tabPane:TabPane;
      
      private var _expends:Vector.<ExpendComp>;
      
      public function Christmas2013Comp()
      {
         super(494,394);
         this._setup();
      }
      
      override public function get width() : Number
      {
         return 494;
      }
      
      override public function get height() : Number
      {
         return 394;
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      override public function close() : void
      {
         if(!isLive)
         {
            this._removeMVC();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(Christmas2013Mediator.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin("Christmas2013ModuleTitle").bitmapData,-16);
         var _loc2_:UISkin = addChild(UIManager.getUISkin("Christmas2013ModuleBG")) as UISkin;
         _loc2_.x = 10;
         _loc2_.y = 64;
         var _loc3_:MovieClip = addChild(AssetManager.getMc("christmas2013module.TreeBG") as MovieClip) as MovieClip;
         _loc3_.x = 266;
         _loc3_.y = -72;
         _loc3_.mouseChildren = false;
         _loc3_.mouseEnabled = false;
         this._tree = addChild(AssetManager.getMc(Texture.TREE) as MovieClip) as MovieClip;
         this._tree.x = 292;
         this._tree.y = 10;
         this.treeBTNState(false);
         var _loc4_:MovieClip = addChild(AssetManager.getMc(Texture.TREE_EFFECT) as MovieClip) as MovieClip;
         _loc4_.x = 266;
         _loc4_.y = -72;
         _loc4_.mouseChildren = false;
         _loc4_.mouseEnabled = false;
         this._initMVC();
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,this);
         this._facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP);
      }
      
      public function treeBTNState(param1:Boolean) : void
      {
         this._tree.mouseChildren = param1;
         this._tree.mouseEnabled = param1;
      }
      
      public function treeBTNVisible(param1:int, param2:Boolean) : void
      {
         this._tree.getChildAt(param1).visible = param2;
      }
      
      public function initComp(param1:Array, param2:Vector.<String>, param3:Vector.<String>, param4:Vector.<int>, param5:Array = null) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:UISprite = null;
         var _loc10_:ExpendComp = null;
         var _loc11_:Button = null;
         var _loc14_:UISkin = null;
         var _loc15_:Label = null;
         var _loc16_:Label = null;
         var _loc17_:Label = null;
         var _loc18_:String = null;
         var _loc19_:String = null;
         this._tabPane = addChild(new TabPane(param1,0,68)) as TabPane;
         this._tabPane.x = 13;
         this._tabPane.y = 54;
         this._tabPane.showbg(null,300);
         var _loc6_:int = int(param4.length);
         var _loc12_:Array = [BTN_BLESSING_SEND,BTN_BLESSING_VIEW];
         var _loc13_:Array = [GL.BLESSING_SEND,GL.BLESSING_VIEW];
         this._expends = new Vector.<ExpendComp>();
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc9_ = new UISprite();
            _loc9_.name = "leftNumSp";
            _loc14_ = _loc9_.addChild(UIManager.getUISkin("Christmas2013ModuleTitle" + param4[_loc7_])) as UISkin;
            _loc14_.x = 10;
            _loc14_.y = 20;
            _loc15_ = _loc9_.addChild(new Label(GL.EVENT_TIME,TextFormatLib.format_0x00FF00_12px)) as Label;
            _loc15_.x = 12;
            _loc15_.y = 162;
            _loc16_ = _loc9_.addChild(new Label(param2[_loc7_],TextFormatLib.format_0x00FF00_12px)) as Label;
            _loc16_.x = 12;
            _loc16_.y = 181;
            if(param4[_loc7_] == 1)
            {
               _loc17_ = _loc9_.addChild(new Label(param3[_loc7_],TextFormatLib.format_0xFF0000_12px)) as Label;
               _loc17_.x = 12;
               _loc17_.y = 294;
               _loc8_ = 0;
               while(_loc8_ < 2)
               {
                  if(_loc8_ == 0)
                  {
                     _loc10_ = _loc9_.addChild(new ExpendComp("christmas2013module.TreeEffectBTNPUTONG",BTN_EXPEND_A,param5[_loc8_],-10,64)) as ExpendComp;
                     _loc10_.x = 30;
                     _loc10_.y = 203;
                  }
                  else
                  {
                     _loc10_ = _loc9_.addChild(new ExpendComp("christmas2013module.TreeEffectBTNGAOJI",BTN_EXPEND_B,param5[_loc8_],-10,66)) as ExpendComp;
                     _loc10_.x = 170;
                     _loc10_.y = 200;
                  }
                  this._expends[_loc8_] = _loc10_;
                  _loc8_++;
               }
               this.treeBTNState(true);
            }
            else if(param4[_loc7_] == 2)
            {
               _loc17_ = new Label("",TextFormatLib.format_0xFF0000_12px);
               _loc17_.x = 12;
               _loc17_.y = 280 - 10;
               _loc17_.name = "leftNumLb";
               if(MainData.getInstance().manlyData.christmasleftNum == 0)
               {
                  _loc18_ = "#ff0000";
               }
               else
               {
                  _loc18_ = "#00ff00";
               }
               _loc19_ = StringUtil.substitute(Globalization.getString("christmasTxt.1"),_loc18_,MainData.getInstance().manlyData.christmasleftNum);
               _loc17_.htmlText = _loc19_;
               _loc9_.addChild(_loc17_);
               _loc8_ = 0;
               while(_loc8_ < 2)
               {
                  _loc11_ = _loc9_.addChild(new Button(_loc13_[_loc8_],null,80)) as Button;
                  _loc11_.name = _loc12_[_loc8_];
                  _loc11_.x = 40;
                  _loc11_.y = 236 - 15;
                  if(_loc8_)
                  {
                     _loc11_.x = 140;
                     _loc11_.y = 236 - 15;
                  }
                  _loc8_++;
               }
            }
            this._tabPane.addToTab(_loc9_,_loc7_);
            _loc7_++;
         }
      }
      
      public function infoLbrefreshLb() : void
      {
         var _loc2_:Label = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc1_:UISprite = this._tabPane.getTabpanObj(this._tabPane,1,"leftNumSp");
         if(_loc1_)
         {
            _loc2_ = _loc1_.getChildByName("leftNumLb") as Label;
            if(_loc2_)
            {
               if(MainData.getInstance().manlyData.christmasleftNum == 0)
               {
                  _loc3_ = "#ff0000";
               }
               else
               {
                  _loc3_ = "#00ff00";
               }
               _loc4_ = StringUtil.substitute(Globalization.getString("christmasTxt.1"),_loc3_,MainData.getInstance().manlyData.christmasleftNum);
               _loc2_.htmlText = _loc4_;
            }
         }
      }
      
      public function playOnce(param1:String, param2:Number = 0, param3:Number = 0, param4:Function = null, param5:Boolean = false, param6:Number = 0) : MovieClip
      {
         var duration:Number;
         var mc:MovieClip = null;
         var complete:Function = null;
         var texture:String = param1;
         var x:Number = param2;
         var y:Number = param3;
         var fun:Function = param4;
         var fade:Boolean = param5;
         var delay:Number = param6;
         complete = function():void
         {
            if(Boolean(mc) && Boolean(mc.parent))
            {
               mc.parent.removeChild(mc);
               fun && fun();
            }
         };
         mc = addChild(AssetManager.getMc(texture)) as MovieClip;
         mc.mouseChildren = false;
         mc.mouseEnabled = false;
         mc.x = x;
         mc.y = y;
         mc.gotoAndStop(1);
         duration = mc.totalFrames / Core.stg.frameRate;
         mc.alpha = 1;
         if(fade)
         {
            TweenLite.from(mc,0.2,{"alpha":0});
            TweenLite.to(mc,duration,{
               "delay":0.2,
               "frame":mc.totalFrames
            });
            TweenLite.to(mc,0.2,{
               "delay":duration,
               "alpha":0,
               "onComplete":complete
            });
         }
         else
         {
            TweenLite.to(mc,duration,{
               "delay":delay,
               "frame":mc.totalFrames,
               "onComplete":complete
            });
         }
         return mc;
      }
      
      public function get expends() : Vector.<ExpendComp>
      {
         return this._expends;
      }
   }
}

