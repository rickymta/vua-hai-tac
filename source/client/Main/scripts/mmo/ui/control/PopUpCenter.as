package mmo.ui.control
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import game.mvc.module.ModuleManager;
   import mmo.Core;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.control.window.CanModifyWindow;
   import mmo.ui.control.window.ConfirmInputWindow;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.ui.control.window.ConfirmWindow2;
   import mmo.ui.control.window.WindowModel;
   import mmo.ui.event.WindowEvent;
   import mmo.utils.Guid;
   
   public class PopUpCenter extends Sprite
   {
      
      private static var uiRoot:Sprite;
      
      private static var modelWinName:String;
      
      public static const CONFIRM_SWITCH_SHOW_WINDOW:String = "confirmSwitchShowWindow";
      
      private static var winList:Object = {};
      
      public function PopUpCenter()
      {
         super();
      }
      
      public static function init(param1:Sprite) : void
      {
         PopUpCenter.uiRoot = param1;
         winList = {};
      }
      
      public static function addPopUp(param1:String, param2:WindowModel, param3:Boolean = false, param4:Boolean = false, param5:Object = null) : void
      {
         param2.winName = param1;
         winList[param1] = param2;
         param4 && param2.setModal(param4);
         WindowEffect.openWindow(param2);
         uiRoot.addChild(param2);
         param2.addEventListener(WindowEvent.Window_Close,winCloseEvent);
         param2.showHander && param2.showHander.call(null,param5);
         param2.show(param5);
         if(param3)
         {
            param2.x = Core.baseStgW - param2.posWidth >> 1;
            param2.y = Core.baseStgH - param2.posHeight >> 1;
         }
         param2.resetLocationScaleForBase();
         param2.reLocation();
      }
      
      public static function removePopUp(param1:String) : void
      {
         var _loc2_:WindowModel = winList[param1] as WindowModel;
         if(!_loc2_)
         {
            return;
         }
         _loc2_.close();
      }
      
      public static function containsWin(param1:String) : Boolean
      {
         if(winList[param1])
         {
            return true;
         }
         return false;
      }
      
      public static function disposeWindow(param1:WindowModel) : void
      {
         param1.isLive = false;
         winCloseHandler(param1);
      }
      
      private static function winCloseEvent(param1:Event) : void
      {
         var _loc2_:WindowModel = param1.currentTarget as WindowModel;
         delete winList[_loc2_.winName];
         WindowEffect.closeWindow(_loc2_,winCloseHandler,[_loc2_]);
      }
      
      private static function winCloseHandler(param1:WindowModel) : void
      {
         Core.stg.focus = null;
         param1.removeEventListener(WindowEvent.Window_Close,winCloseEvent);
         param1.closeHander && param1.closeHander.call();
         param1.parent && param1.parent.removeChild(param1);
         if(!param1.isLive)
         {
            trace("销毁模块");
            param1.dispose();
            ModuleManager.instance.delContent(param1.winName);
         }
      }
      
      public static function alertWin(param1:String, param2:Point = null, param3:Function = null, param4:Boolean = false, param5:Boolean = false, param6:int = 230) : AlertWindow
      {
         var _loc7_:AlertWindow = new AlertWindow(param1,param3,param5,param6);
         if(param2)
         {
            _loc7_.x = param2.x;
            _loc7_.y = param2.y;
         }
         addPopUp(Guid.getUID(),_loc7_,!param2,param4);
         return _loc7_;
      }
      
      public static function popModifyWin(param1:String, param2:String, param3:String, param4:Function = null, param5:Function = null, param6:Boolean = false, param7:Point = null) : CanModifyWindow
      {
         var _loc8_:CanModifyWindow = new CanModifyWindow(param1,param2,param3,param4,param5);
         if(param7)
         {
            _loc8_.x = param7.x;
            _loc8_.y = param7.y;
         }
         addPopUp(Guid.getUID(),_loc8_,!param7,param6);
         return _loc8_;
      }
      
      public static function confirmWin(param1:String, param2:Function = null, param3:Function = null, param4:int = 0, param5:Boolean = false, param6:Point = null) : ConfirmWindow
      {
         var _loc7_:ConfirmWindow = new ConfirmWindow(param1,param2,param3,param4);
         if(param6)
         {
            _loc7_.x = param6.x;
            _loc7_.y = param6.y;
         }
         addPopUp(Guid.getUID(),_loc7_,!param6,param5);
         return _loc7_;
      }
      
      public static function confirmWin2(param1:String, param2:Function = null, param3:Function = null, param4:String = "", param5:String = "", param6:Boolean = false, param7:Point = null) : ConfirmWindow2
      {
         var _loc8_:ConfirmWindow2 = new ConfirmWindow2(param1,param2,param3,param4,param5);
         if(param7)
         {
            _loc8_.x = param7.x;
            _loc8_.y = param7.y;
         }
         addPopUp(Guid.getUID(),_loc8_,!param7,param6);
         return _loc8_;
      }
      
      public static function confirmSwitchShowWin(param1:Sprite, param2:String, param3:String, param4:Function = null, param5:Function = null, param6:int = 0, param7:Boolean = false, param8:Point = null, param9:Boolean = false) : ConfirmSwitchShowWindow
      {
         var _loc10_:ConfirmSwitchShowWindow = winList[param1.name + CONFIRM_SWITCH_SHOW_WINDOW + param2];
         if(!_loc10_)
         {
            _loc10_ = winList[param1.name + CONFIRM_SWITCH_SHOW_WINDOW + param2] = new ConfirmSwitchShowWindow(param3,param4,param5,param6);
         }
         _loc10_.content = param3;
         _loc10_.okFn = param4;
         _loc10_.noFn = param5;
         _loc10_.content = param3;
         _loc10_.btnType = param6;
         if(param9)
         {
            _loc10_.cbAlertAgain.isCheck = false;
            if(param8)
            {
               _loc10_.x = param8.x;
               _loc10_.y = param8.y;
            }
            addPopUp(Guid.getUID(),_loc10_,!param8,param7);
         }
         else if(_loc10_.isAlertAgain)
         {
            if(param8)
            {
               _loc10_.x = param8.x;
               _loc10_.y = param8.y;
            }
            addPopUp(Guid.getUID(),_loc10_,!param8,param7);
         }
         return _loc10_;
      }
      
      public static function confirmInputWin(param1:String, param2:Function = null, param3:Function = null, param4:int = 1, param5:Boolean = false, param6:Point = null) : ConfirmInputWindow
      {
         var _loc7_:ConfirmInputWindow = new ConfirmInputWindow(param1,param2,param3,param4);
         if(param6)
         {
            _loc7_.x = param6.x;
            _loc7_.y = param6.y;
         }
         addPopUp(Guid.getUID(),_loc7_,!param6,param5);
         return _loc7_;
      }
      
      public static function closeActiveWin() : Boolean
      {
         var _loc2_:WindowModel = null;
         if(!uiRoot.numChildren)
         {
            return false;
         }
         var _loc1_:* = int(uiRoot.numChildren - 1);
         while(_loc1_ > -1)
         {
            _loc2_ = uiRoot.getChildAt(_loc1_) as WindowModel;
            if(_loc2_)
            {
               if(_loc2_.canEscClose)
               {
                  _loc2_.close();
                  return true;
               }
            }
            _loc1_--;
         }
         return false;
      }
      
      public static function reLayout() : void
      {
         var _loc1_:WindowModel = null;
         for each(_loc1_ in winList)
         {
            _loc1_.reLocation();
         }
         WindowModel.reSizeModal();
      }
      
      public static function getAllWindowName() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in winList)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public static function closeAllWindow() : void
      {
         var _loc1_:WindowModel = null;
         for each(_loc1_ in winList)
         {
            _loc1_.close();
         }
      }
      
      public static function closeAllWindowWithout(param1:Array) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in winList)
         {
            if(param1.indexOf(_loc2_) == -1)
            {
               winList[_loc2_].close();
            }
         }
      }
      
      public static function handlerKeyboard(param1:Object) : void
      {
         if(!uiRoot.numChildren)
         {
            return;
         }
         var _loc2_:WindowModel = uiRoot.getChildAt(uiRoot.numChildren - 1) as WindowModel;
         if(_loc2_)
         {
            _loc2_.handlerKeyboard(param1);
         }
      }
      
      public static function getWinByName(param1:String) : WindowModel
      {
         if(winList[param1])
         {
            return winList[param1];
         }
         return null;
      }
      
      public static function center(param1:WindowModel) : void
      {
         param1.x = Core.baseStgW - param1.posWidth >> 1;
         param1.y = Core.baseStgH - param1.posHeight >> 1;
         param1.resetLocationScaleForBase();
         param1.reLocation();
      }
   }
}

