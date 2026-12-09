package manager
{
   import control.cache.CacheManager;
   import display.grid.BattleGridOfTW;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.utils.getQualifiedClassName;
   import game.data.battle.TeamWarModuleParams;
   import mmo.ui.control.UISprite;
   
   public class SourceManagerOfTW extends EventDispatcher
   {
      
      private static var _instance:SourceManagerOfTW;
      
      public var warlayer:UISprite;
      
      public var textlayer:UISprite;
      
      public var toplayer:UISprite;
      
      public var backGroundLayer:UISprite;
      
      public var backGround:Bitmap;
      
      public var grid1:BattleGridOfTW;
      
      public var grid2:BattleGridOfTW;
      
      public var grid3:BattleGridOfTW;
      
      private var cache:CacheManager;
      
      public var battledata:TeamWarModuleParams;
      
      private var c:uint = 0;
      
      public function SourceManagerOfTW()
      {
         super();
      }
      
      public static function get instance() : SourceManagerOfTW
      {
         if(!_instance)
         {
            _instance = new SourceManagerOfTW();
         }
         return _instance;
      }
      
      public function cacheItem(param1:Object) : void
      {
         if(!this.cache)
         {
            this.cache = new CacheManager(50);
         }
         if(param1)
         {
            this.cache.push(param1);
         }
      }
      
      public function hasDefine(param1:String) : Boolean
      {
         if(Boolean(this.warlayer) && Boolean(this.warlayer.loaderInfo))
         {
            return this.warlayer.loaderInfo.applicationDomain.hasDefinition(param1);
         }
         return false;
      }
      
      public function getRoleActionAnimation(param1:String, param2:String) : MovieClip
      {
         var _loc3_:String = param1 + "_" + param2 + "_small";
         if(this.hasDefine(_loc3_))
         {
            return this.getAnimationByName(_loc3_);
         }
         throw new Error("未找到素材:" + _loc3_ + " ::bug id : 2011-12-31 11:14:28");
      }
      
      public function getAnimationByName(param1:String) : MovieClip
      {
         var mc:MovieClip = null;
         var cld:Class = null;
         var className:String = null;
         var name:String = param1;
         if(!this.cache)
         {
            this.cache = new CacheManager(50);
         }
         try
         {
            if(this.warlayer.loaderInfo.applicationDomain.hasDefinition(name))
            {
               cld = this.warlayer.loaderInfo.applicationDomain.getDefinition(name) as Class;
               className = getQualifiedClassName(cld);
               if(!this.cache.hasElement(className))
               {
                  ++this.c;
                  mc = new cld();
               }
               else
               {
                  mc = this.cache.get(className) as MovieClip;
               }
            }
         }
         catch(e:*)
         {
            throw new Error("未找到动画:" + name + " ::bug id : 2011-12-31 11:15:05");
         }
         return mc;
      }
      
      public function isMonster(param1:uint) : Boolean
      {
         if(param1 < 10000000)
         {
            return true;
         }
         return false;
      }
      
      public function dispose() : void
      {
         this.warlayer = null;
         this.textlayer = null;
         this.backGroundLayer = null;
         this.backGround = null;
         this.toplayer = null;
         if(this.backGround)
         {
            this.backGround.bitmapData.dispose();
            this.backGround = null;
         }
         if(this.cache)
         {
            this.cache;
         }
         this.grid1 = null;
         this.grid2 = null;
         this.grid3 = null;
      }
   }
}

