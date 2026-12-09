package game.mvc.module
{
   import flash.display.DisplayObject;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.utils.dataLoader.model.LoadDataItem;
   
   public class ModuleManager extends EventDispatcher
   {
      
      private static var _instance:ModuleManager;
      
      private var dicPaths:Object;
      
      private var dicParts:Object;
      
      private var dicIns:Object;
      
      private var dicCl:Object;
      
      private var preLoadArr:Array;
      
      private var moduleGroup:Dictionary;
      
      public function ModuleManager()
      {
         super();
         this.dicCl = {};
         this.dicIns = {};
         this.dicPaths = {};
         this.dicParts = {};
         this.preLoadArr = [];
         this.moduleGroup = new Dictionary();
      }
      
      public static function get instance() : ModuleManager
      {
         return _instance = _instance || new ModuleManager();
      }
      
      public function addPreLoad(... rest) : void
      {
         this.preLoadArr = this.preLoadArr.concat(rest);
      }
      
      public function initModules(param1:XML, param2:Function = null) : void
      {
         var _loc3_:Array = null;
         var _loc4_:XML = null;
         var _loc5_:XML = null;
         var _loc6_:XML = null;
         for each(_loc4_ in param1.module)
         {
            _loc3_ = [];
            if(_loc4_.url.toString() != "")
            {
               _loc3_.push(_loc4_.url.toString());
            }
            if(_loc4_.hasOwnProperty("res"))
            {
               for each(_loc6_ in _loc4_.res.resUrl)
               {
                  _loc3_.push(_loc6_.toString());
               }
            }
            for each(_loc5_ in _loc4_.part)
            {
               this.dicPaths[_loc5_.@moduleName] = _loc3_;
               this.dicParts[_loc5_.@moduleName] = _loc5_.@className.toString();
            }
         }
         if(this.preLoadArr.length)
         {
            this.loadModuleHandler(this.preLoadArr,param2);
         }
         else
         {
            param2 && param2();
         }
      }
      
      public function registModule(param1:String, param2:Class) : void
      {
         this.dicCl[param1] = param2;
      }
      
      private function clearModuleLoadPaths(param1:String) : void
      {
         delete this.dicPaths[param1];
      }
      
      public function createModule(param1:String) : void
      {
         var moduleName:String = param1;
         if(!this.readyModule(moduleName))
         {
            this.loadModule(moduleName,function():void
            {
               getContent(moduleName);
            });
         }
         else
         {
            this.getContent(moduleName);
         }
      }
      
      public function handlerModule(param1:ModuleParams) : void
      {
         var moduleParams:ModuleParams = param1;
         var onComplete:Function = function():void
         {
            dispatchEvent(new ModuleEvent(moduleParams,ModuleEvent.moduleLoaded));
         };
         var onProgress:Function = function():void
         {
            dispatchEvent(new ModuleEvent({
               "pro":Core.dataLib.proPercent,
               "moduleName":moduleParams.moduleName
            },ModuleEvent.moduleLoadProgress));
         };
         var onError:Function = function():void
         {
            dispatchEvent(new ModuleEvent(moduleParams.moduleName,ModuleEvent.moduleLoadError));
         };
         this.dispatchEvent(new ModuleEvent(moduleParams.moduleName,ModuleEvent.moduleStartLoad));
         this.loadModule(moduleParams.moduleName,onComplete,onProgress,onError);
      }
      
      public function readyModule(param1:String) : Boolean
      {
         return Boolean(this.dicCl[param1]) && !this.dicPaths[param1];
      }
      
      public function getContent(param1:String) : Object
      {
         var _loc2_:Class = null;
         if(!this.dicIns[param1])
         {
            _loc2_ = this.dicCl[param1] as Class;
            this.dicIns[param1] = new _loc2_();
         }
         return this.dicIns[param1] as Object;
      }
      
      public function getAllOpenModuleName() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in this.dicIns)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function chkContent(param1:String) : Boolean
      {
         return this.dicIns[param1];
      }
      
      public function chkModuleIsOpen(param1:String) : Boolean
      {
         var _loc2_:DisplayObject = this.dicIns[param1] as DisplayObject;
         if(!_loc2_ || !_loc2_.parent)
         {
            return false;
         }
         return true;
      }
      
      public function delContent(param1:String) : void
      {
         delete this.dicIns[param1];
      }
      
      public function loadModuleHandler(param1:Array, param2:Function = null, param3:Function = null, param4:Function = null) : void
      {
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < param1.length)
         {
            _loc7_ = this.dicPaths[param1[_loc6_]];
            if(_loc7_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  if(!Core.dataLib.chkData(_loc7_[_loc8_]))
                  {
                     _loc5_.push(_loc7_[_loc8_]);
                  }
                  _loc8_++;
               }
            }
            _loc6_++;
         }
         if(_loc5_.length)
         {
            Core.dataLib.load(_loc5_,param2,param3,null,LoadDataItem.pri_hight,param4);
         }
         else
         {
            param2 && param2();
         }
      }
      
      public function getModuleLoadUrls(param1:String) : Array
      {
         var _loc2_:Array = this.dicPaths[param1];
         return _loc2_.concat();
      }
      
      private function loadModule(param1:String, param2:Function = null, param3:Function = null, param4:Function = null) : void
      {
         var isLoaded:Boolean;
         var paths:Array = null;
         var url:String = null;
         var loadComplete:Function = null;
         var moduleName:String = param1;
         var loadComFn:Function = param2;
         var loadProgressFn:Function = param3;
         var loadErrorFn:Function = param4;
         loadComplete = function():void
         {
            var _loc1_:IModule = null;
            var _loc2_:String = null;
            if(!dicCl[moduleName])
            {
               _loc1_ = Core.dataLib.getObject(paths[0].toString()) as IModule;
               initModuleGroup(_loc1_);
               _loc2_ = dicParts[moduleName];
               registModule(moduleName,getDefinitionByName(_loc2_) as Class);
            }
            clearModuleLoadPaths(moduleName);
            loadComFn && loadComFn();
         };
         paths = this.dicPaths[moduleName] as Array;
         if(!paths)
         {
            throw new Error("模块路径不存在,检查配置module.xml," + moduleName);
         }
         isLoaded = true;
         for each(url in paths)
         {
            if(!Core.dataLib.chkData(url))
            {
               isLoaded = false;
               break;
            }
         }
         if(isLoaded)
         {
            loadComplete();
         }
         else
         {
            Core.dataLib.load(paths,loadComplete,loadProgressFn,null,LoadDataItem.pri_hight,loadErrorFn);
         }
      }
      
      public function initModuleGroup(param1:IModule) : void
      {
         if(!param1)
         {
            throw new Error("模块需要实现IModule接口");
         }
         if(!this.moduleGroup[param1])
         {
            param1.init();
         }
         this.moduleGroup[param1] = true;
      }
      
      public function getModule(param1:String) : DisplayObject
      {
         return this.dicIns[param1];
      }
   }
}

