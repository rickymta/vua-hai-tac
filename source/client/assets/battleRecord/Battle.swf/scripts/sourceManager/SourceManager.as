package sourceManager
{
   import battleConfig.BattleConfiger;
   import controler.FightCommandParser;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.BaseActionCollection;
   import display.AbBaseRenderItem;
   import display.BattleMovieClip;
   import display.BenchMovieClip;
   import display.BitmapDataListADT;
   import display.grid.BattleGrid;
   import display.movieclip2bitmap.MovieClipToBitmapDataTranslater;
   import flash.display.BitmapData;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.modules.battle.cache.CacheManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import model.SpriteSheetADT;
   import mx.events.PropertyChangeEvent;
   import util.DisplayHelper;
   
   public class SourceManager extends EventDispatcher
   {
      
      private static var _instance:SourceManager;
      
      public static var onLineDebug:Boolean = false;
      
      public static var record:Boolean = false;
      
      public static var traceInfo:Boolean = false;
      
      public static var mode:String = MODE_DEBUG;
      
      public static const MODE_DEBUG:String = "MODE_DEBUG";
      
      public static const MODE_RELEASE:String = "MODE_RELEASE";
      
      public static const MODE_LOCALTEST:String = "MODE_LOCALTEST";
      
      public static const MODE_ONLINE:String = "MODE_ONLINE";
      
      public static const MODE_RECORD:String = "RECORD";
      
      private var _commandData:FightCommandParser;
      
      private var _mainContainer:Sprite;
      
      private var _userInfoLayer:Sprite;
      
      private var _magicLayer:UISprite;
      
      private var _animationCanvas:UISprite;
      
      private var _underAnimationLayer:UISprite;
      
      private var _warLayer:UISprite;
      
      private var _killBarLayer:Sprite;
      
      private var _grid:BattleGrid;
      
      private var _dic:Dictionary = new Dictionary();
      
      private var _spriteSheetDataDic:Object = new Object();
      
      private var _actionCollection:BaseActionCollection;
      
      private var _swfAnimationConfig:SwfAnimationConfigMap;
      
      private var _bitmapDataDic:Object = {};
      
      private var _round:int;
      
      private var cacheManager:CacheManager;
      
      private var imgList:Array = [];
      
      private const ROLE_TAGE:String = "role_";
      
      private var _tweenDic:Dictionary = new Dictionary();
      
      public var _backGround:BitmapData;
      
      public var backGroundCanvas:Sprite;
      
      public var fakeBattleData:Boolean = false;
      
      public var debug:Boolean = false;
      
      public var imgManager:BackGroudImgManager;
      
      public function SourceManager()
      {
         super();
      }
      
      public static function get instance() : SourceManager
      {
         if(!_instance)
         {
            _instance = new SourceManager();
         }
         return _instance;
      }
      
      public static function getRandomInt(param1:int, param2:int) : int
      {
         return Math.round(Math.random() * (param2 - param1) + param1);
      }
      
      public function getModelStringID(param1:uint, param2:uint) : String
      {
         if(Boolean(param1) && SourceManager.instance.isMonster(param2))
         {
            return param2.toString();
         }
         return param1.toString();
      }
      
      public function getHeroModelid(param1:Object) : String
      {
         var _loc5_:String = null;
         var _loc2_:String = String(param1.htid);
         var _loc3_:String = String(param1.htid);
         var _loc4_:String = String(param1.hid);
         if(Boolean(_loc2_) && Boolean(SourceManager.instance.isMonster(uint(_loc2_))) && !SourceManager.instance.debug)
         {
            _loc2_ = _loc4_;
         }
         if(_loc2_ == null)
         {
            throw new Error("htid为空!");
         }
         var _loc6_:RegExp = /^[A-Za-z]/;
         if(!_loc6_.test(_loc3_))
         {
            if(SourceManager.mode == SourceManager.MODE_ONLINE)
            {
               if(_loc2_.toString().charAt() == "1")
               {
                  _loc5_ = HeroDataUtil.getHeroModelid(int(_loc2_));
               }
               else
               {
                  _loc5_ = _loc2_.toString();
               }
            }
            else
            {
               _loc5_ = String(_loc2_);
            }
         }
         else
         {
            _loc5_ = _loc2_;
         }
         return _loc5_;
      }
      
      public function getModelIDWithString(param1:String) : String
      {
         var _loc2_:String = param1.charAt();
         var _loc3_:RegExp = /^[A-Za-z]/;
         if(_loc3_.test(param1))
         {
            param1 = param1.slice(1);
            if(_loc2_ == "A")
            {
               param1 = String(uint(param1) + 10000);
            }
            else
            {
               param1 = String(uint(param1) + 100000);
            }
         }
         return param1;
      }
      
      public function getBackgroundImg(param1:uint) : BitmapData
      {
         return this.imgList[param1];
      }
      
      public function pushImg(param1:BitmapData) : void
      {
         this.imgList.push(param1);
      }
      
      public function getGameResultBitmap(param1:String) : BitmapData
      {
         var _loc2_:BitmapData = null;
         if(param1.toLowerCase() == "f")
         {
            _loc2_ = SourceManager.instance.getBitmapDataByName("battle_result_lose");
         }
         else if(param1.toLowerCase() == "e")
         {
            _loc2_ = SourceManager.instance.getBitmapDataByName("battle_result_ping");
         }
         else
         {
            _loc2_ = SourceManager.instance.getBitmapDataByName("battle_result_win");
         }
         return _loc2_;
      }
      
      public function getSpriteSheetData(param1:String) : SpriteSheetADT
      {
         var _loc2_:SpriteSheetADT = null;
         var _loc3_:BitmapData = null;
         var _loc4_:Vector.<Rectangle> = null;
         var _loc5_:Vector.<Rectangle> = null;
         var _loc6_:XML = null;
         var _loc7_:uint = 0;
         var _loc8_:XML = null;
         var _loc9_:int = 0;
         if(this._spriteSheetDataDic[param1] == null)
         {
            _loc2_ = new SpriteSheetADT();
            _loc3_ = this.getBitmapDataByName(param1);
            _loc4_ = new Vector.<Rectangle>();
            _loc5_ = new Vector.<Rectangle>();
            if(_loc6_)
            {
               if(uint(_loc6_.@scale) > 1)
               {
                  _loc2_.scale = uint(_loc6_.@scale);
               }
               _loc7_ = uint(_loc6_.children().length());
               _loc9_ = 0;
               while(_loc9_ < _loc7_)
               {
                  _loc8_ = _loc6_.children()[_loc9_];
                  _loc4_.push(new Rectangle(_loc8_.@x,_loc8_.@y,_loc8_.@width,_loc8_.@height));
                  _loc5_.push(new Rectangle(-int(_loc8_.@frameX),-int(_loc8_.@frameY),_loc8_.@frameWidth,_loc8_.@frameHeight));
                  _loc9_++;
               }
            }
            _loc2_.bitmapData = _loc3_;
            _loc2_.bitmapOnSourcePostion = _loc4_;
            _loc2_.displayPostions = _loc5_;
            _loc2_.sourceName = param1;
            this._spriteSheetDataDic[param1] = _loc2_;
         }
         else
         {
            _loc2_ = this._spriteSheetDataDic[param1] as SpriteSheetADT;
         }
         return _loc2_;
      }
      
      public function getBitmapDataByName(param1:String) : BitmapData
      {
         var _loc4_:Class = null;
         if(this._bitmapDataDic[param1] != null)
         {
            return this._bitmapDataDic[param1];
         }
         var _loc2_:UISkin = UIManager.getUISkin(param1);
         var _loc3_:BitmapData = _loc2_.bitmapData;
         if(this.hasDefine(param1))
         {
            _loc4_ = getDefinitionByName(param1) as Class;
            _loc3_ = new _loc4_() as BitmapData;
            this._bitmapDataDic[param1] = _loc3_;
         }
         else if(this._mainContainer.stage.loaderInfo.applicationDomain.hasDefinition(param1))
         {
            _loc4_ = this._animationCanvas.loaderInfo.applicationDomain.getDefinition(param1) as Class;
            _loc3_ = new _loc4_() as BitmapData;
            this._bitmapDataDic[param1] = _loc3_;
         }
         return _loc3_;
      }
      
      public function isMulityKeyAnimation(param1:String) : Boolean
      {
         var _loc9_:String = null;
         var _loc11_:FrameLabel = null;
         var _loc12_:BitmapDataListADT = null;
         var _loc2_:MovieClip = this.getMovieClipAnimation(param1);
         this.mainContainer.addChild(_loc2_);
         var _loc3_:uint = uint(_loc2_.totalFrames);
         var _loc4_:uint = 1;
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         var _loc7_:Array = _loc2_.currentLabels;
         var _loc8_:uint = 0;
         var _loc10_:uint = 0;
         while(_loc10_ < _loc3_)
         {
            if(Boolean(_loc7_) && _loc7_.length > 0)
            {
               _loc11_ = _loc7_[_loc8_] as FrameLabel;
               while(Boolean(_loc11_) && _loc11_.frame == _loc4_)
               {
                  if(_loc4_ <= 1 && _loc11_.name.indexOf("speed") >= 0)
                  {
                     _loc9_ = _loc11_.name;
                  }
                  if(Boolean(_loc11_.name) && _loc11_.name.indexOf("sound") < 0)
                  {
                     _loc5_.push(_loc4_);
                  }
                  else
                  {
                     _loc6_.push(_loc11_);
                  }
                  _loc8_++;
                  _loc11_ = _loc7_[_loc8_] as FrameLabel;
               }
            }
            _loc2_.gotoAndStop(_loc4_);
            _loc4_++;
            _loc10_++;
         }
         DisplayHelper.removeFromStage(_loc2_);
         if(Boolean(_loc5_) && _loc5_.length > 1)
         {
            return true;
         }
         return false;
      }
      
      public function isMonster(param1:uint) : Boolean
      {
         if(param1 < 10000000)
         {
            return true;
         }
         return false;
      }
      
      public function getBitmapDataListADT(param1:String) : BitmapDataListADT
      {
         if(this.index(param1))
         {
            return (this._dic[param1] as BitmapDataListADT).clone();
         }
         var _loc2_:MovieClip = this.getMovieClipAnimation(param1);
         this.mainContainer.addChild(_loc2_);
         var _loc3_:AnimationJumpFrameConfigFile = BattleConfiger.getInstance().getJumpFrameConfig(param1);
         var _loc4_:BitmapDataListADT = MovieClipToBitmapDataTranslater.movieClipToBitmap(_loc2_,_loc3_);
         this.mainContainer.removeChild(_loc2_);
         this._dic[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getSkinByName(param1:String) : UISkin
      {
         return UIManager.getUISkin(param1);
      }
      
      public function getRoleStringId(param1:uint) : String
      {
         var _loc2_:String = param1.toString();
         var _loc3_:uint = 4;
         var _loc4_:uint = 4 - _loc2_.length;
         var _loc5_:String = "";
         while(_loc4_ > 0)
         {
            _loc4_--;
            _loc5_ += "0";
         }
         return _loc5_ + _loc2_;
      }
      
      public function getRoleDirection(param1:String) : int
      {
         return 0;
      }
      
      public function getRoleRageActionName(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc2_:String = "";
         _loc2_ = param1 + "_" + "rageSkill";
         if(Boolean(this.mainContainer) && Boolean(this.mainContainer.loaderInfo))
         {
            _loc3_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc2_);
            if(!_loc3_)
            {
               if(!_loc3_)
               {
                  _loc2_ = param1 + "_" + "attacks";
                  _loc3_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc2_);
                  if(!_loc3_)
                  {
                     Config.clientDebug && PopUpCenter.alertWin("SourceManager->前台错误->getRoleRageActionName 没有 " + _loc2_ + "类定义::bug id : 2012-1-31 17:24:36");
                     _loc2_ = "";
                  }
               }
            }
         }
         else
         {
            Config.clientDebug && PopUpCenter.alertWin("SourceManager->前台错误->getRoleRageActionName 没有 " + _loc2_ + "类定义::bug id : 2012-1-31 17:24:36");
            _loc2_ = "";
         }
         return _loc2_;
      }
      
      public function getRoleMoveActionName(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc2_:String = "";
         _loc2_ = _loc2_ + param1 + "_jump";
         if(Boolean(this.mainContainer) && Boolean(this.mainContainer.loaderInfo))
         {
            _loc3_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc2_);
            if(!_loc3_)
            {
               _loc2_ = param1 + "_" + "stand";
               _loc3_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc2_);
               if(!_loc3_)
               {
                  _loc2_ = "";
               }
            }
         }
         return _loc2_;
      }
      
      public function getRoleActionName(param1:String, param2:String) : String
      {
         var _loc4_:Boolean = false;
         var _loc3_:String = "";
         _loc3_ = _loc3_ + param2 + "_" + param1;
         if(Boolean(this.mainContainer) && Boolean(this.mainContainer.loaderInfo))
         {
            _loc4_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc3_);
            if(!_loc4_)
            {
               _loc3_ = param2 + "_" + "attacks";
               _loc4_ = this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc3_);
               if(!_loc4_)
               {
                  _loc3_ = "";
               }
            }
         }
         else
         {
            if(Config.clientDebug)
            {
               PopUpCenter.alertWin("模型:" + param2 + ",没有动作:" + param1);
            }
            _loc3_ = "";
         }
         return _loc3_;
      }
      
      public function releaseSource() : void
      {
         var _loc1_:BitmapDataListADT = null;
         var _loc2_:BitmapData = null;
         if(this.cacheManager)
         {
            this.cacheManager.dispose();
         }
         if(this._dic)
         {
            for each(_loc1_ in this._dic)
            {
               if(_loc1_)
               {
                  _loc1_.dispose();
               }
            }
         }
         if(this._bitmapDataDic)
         {
            for each(_loc2_ in this._bitmapDataDic)
            {
               if(_loc2_)
               {
                  _loc2_.dispose();
               }
            }
         }
         this._bitmapDataDic = {};
         this._dic = new Dictionary();
         this._userInfoLayer = null;
         this._magicLayer = null;
         this._animationCanvas = null;
         this._warLayer = null;
      }
      
      private function index(param1:String) : Boolean
      {
         if(!this._dic)
         {
            this._dic = new Dictionary();
         }
         if(this._dic[param1] != null)
         {
            return true;
         }
         return false;
      }
      
      public function cacheItem(param1:Object) : void
      {
         if(!this.cacheManager)
         {
            this.cacheManager = new CacheManager(80);
         }
      }
      
      public function getRenderItem(param1:String) : AbBaseRenderItem
      {
         return new BattleMovieClip(param1);
      }
      
      public function getBenchRenderItem(param1:String) : AbBaseRenderItem
      {
         return new BenchMovieClip(param1);
      }
      
      public function getMovieClipAnimation(param1:String, param2:Boolean = false) : MovieClip
      {
         var _loc5_:MovieClip = null;
         if(this.cacheManager == null)
         {
            this.cacheManager = new CacheManager(50);
         }
         if(!this.hasDefine(param1))
         {
            throw new Error("SourceManager not found animationName:" + param1);
         }
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         var _loc4_:String = getQualifiedClassName(_loc3_);
         if(!this.cacheManager.hasElement(_loc4_))
         {
            _loc5_ = new _loc3_() as MovieClip;
         }
         else
         {
            _loc5_ = this.cacheManager.get(_loc4_) as MovieClip;
         }
         _loc5_.visible = true;
         return _loc5_;
      }
      
      public function get magicLayer() : UISprite
      {
         return this._magicLayer;
      }
      
      public function set magicLayer(param1:UISprite) : void
      {
         this._magicLayer = param1;
      }
      
      public function get animationCanvas() : UISprite
      {
         return this._animationCanvas;
      }
      
      public function set animationCanvas(param1:UISprite) : void
      {
         this._animationCanvas = param1;
      }
      
      public function get userInfoLayer() : Sprite
      {
         return this._userInfoLayer;
      }
      
      public function set userInfoLayer(param1:Sprite) : void
      {
         this._userInfoLayer = param1;
      }
      
      public function get warLayer() : UISprite
      {
         return this._warLayer;
      }
      
      public function set warLayer(param1:UISprite) : void
      {
         this._warLayer = param1;
      }
      
      public function get underAnimationLayer() : UISprite
      {
         return this._underAnimationLayer;
      }
      
      public function set underAnimationLayer(param1:UISprite) : void
      {
         this._underAnimationLayer = param1;
      }
      
      public function get mainContainer() : Sprite
      {
         return this._mainContainer;
      }
      
      public function set mainContainer(param1:Sprite) : void
      {
         this._mainContainer = param1;
      }
      
      public function get grid() : BattleGrid
      {
         return this._grid;
      }
      
      public function set grid(param1:BattleGrid) : void
      {
         this._grid = param1;
      }
      
      public function pushGabage(param1:IAction) : void
      {
         !this._actionCollection && (this._actionCollection = new BaseActionCollection());
         this.collection.pushOneCommand(param1);
      }
      
      public function get collection() : BaseActionCollection
      {
         !this._actionCollection && (this._actionCollection = new BaseActionCollection());
         return this._actionCollection;
      }
      
      public function get round() : int
      {
         return this._round;
      }
      
      public function hasKillBanner(param1:String) : Boolean
      {
         var _loc2_:String = this.getRageSkillName(param1);
         if(Boolean(this.mainContainer) && Boolean(this.mainContainer.loaderInfo))
         {
            return this.mainContainer.loaderInfo.applicationDomain.hasDefinition(_loc2_);
         }
         return false;
      }
      
      public function hasDefine(param1:String) : Boolean
      {
         if(Boolean(this.mainContainer) && Boolean(this.mainContainer.loaderInfo))
         {
            return this.mainContainer.loaderInfo.applicationDomain.hasDefinition(param1);
         }
         return false;
      }
      
      public function getRageSkillName(param1:String) : String
      {
         return param1 + "_rageSkillBar";
      }
      
      private function set _108704142round(param1:int) : void
      {
         this._round = param1;
      }
      
      public function get killBarLayer() : Sprite
      {
         return this._killBarLayer;
      }
      
      public function set killBarLayer(param1:Sprite) : void
      {
         this._killBarLayer = param1;
      }
      
      public function get commandData() : FightCommandParser
      {
         return this._commandData;
      }
      
      public function set commandData(param1:FightCommandParser) : void
      {
         this._commandData = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function set round(param1:int) : void
      {
         var _loc2_:Object = this.round;
         if(_loc2_ !== param1)
         {
            this._108704142round = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"round",_loc2_,param1));
            }
         }
      }
   }
}

