package game.drag
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class DragManager
   {
      
      private static var _defaultOverHandler:Function;
      
      private static var _defaultDropHandler:Function;
      
      private static var _setStopDragEvent:String;
      
      private static var _dragTarget:DragSprite;
      
      private static var _overTarget:IDropable;
      
      private static var _dragBase:DisplayObjectContainer;
      
      private static var _targetPrimaryMouseEnable:Boolean;
      
      private static var _targetPrimaryMouseChildren:Boolean;
      
      public static const OVER:String = "dragOver";
      
      public static const OUT:String = "dragOut";
      
      public static const DROP:String = "dragDrop";
      
      private static var _event_HandlerDic:Dictionary = new Dictionary();
      
      private static const _dropalbeMap:Vector.<IDropable> = Vector.<IDropable>([]);
      
      public function DragManager()
      {
         super();
      }
      
      public static function setDefaultOverHandler(param1:Function) : void
      {
         _defaultOverHandler = param1;
      }
      
      public static function setDefaultDropHandler(param1:Function) : void
      {
         _defaultDropHandler = param1;
      }
      
      private static function hasEventLister(param1:String, param2:Function) : Boolean
      {
         return param1 in _event_HandlerDic && _event_HandlerDic[param1] == param2;
      }
      
      public static function setStopDragEvent(param1:String) : void
      {
         if(_setStopDragEvent == param1)
         {
            return;
         }
         _setStopDragEvent = param1;
         if(Boolean(_dragBase) && !hasEventLister(_setStopDragEvent,onEvent))
         {
            _dragBase.addEventListener(_setStopDragEvent,onEvent);
            _event_HandlerDic[_setStopDragEvent] == onEvent;
         }
      }
      
      private static function onEvent(param1:Event) : void
      {
         stopDrag();
      }
      
      public static function isDraging() : Boolean
      {
         return Boolean(_dragTarget);
      }
      
      public static function get dragTarget() : DragSprite
      {
         return _dragTarget;
      }
      
      public static function get overTarget() : IDropable
      {
         return _overTarget;
      }
      
      public static function get dragBase() : DisplayObjectContainer
      {
         return _dragBase;
      }
      
      public static function set dragBase(param1:DisplayObjectContainer) : void
      {
         if(_dragBase == param1)
         {
            return;
         }
         destroy();
         _dragBase = param1;
         if(Boolean(_setStopDragEvent) && !hasEventLister(_setStopDragEvent,onEvent))
         {
            _dragBase.addEventListener(_setStopDragEvent,onEvent);
            _event_HandlerDic[_setStopDragEvent] == onEvent;
         }
      }
      
      public static function destroy() : void
      {
         if(_dragBase)
         {
            _dragBase.removeEventListener(MouseEvent.MOUSE_OVER,dragOverHandler,true);
            _dragBase.removeEventListener(MouseEvent.MOUSE_OUT,dragOutHandler,true);
            if(hasEventLister(_setStopDragEvent,onEvent))
            {
               _dragBase.removeEventListener(_setStopDragEvent,onEvent);
               delete _event_HandlerDic[_setStopDragEvent];
            }
            _dragTarget = null;
            _overTarget = null;
            _setStopDragEvent = null;
            _dragBase = null;
         }
      }
      
      private static function dragOutHandler(param1:MouseEvent) : void
      {
         if(!isDraging())
         {
            return;
         }
         if(param1.target == _dragTarget)
         {
            return;
         }
         param1.stopImmediatePropagation();
         _overTarget && _overTarget.dragHandler(DragManager.OUT,_dragTarget,_overTarget);
         _overTarget = null;
      }
      
      private static function dragOverHandler(param1:MouseEvent) : void
      {
         if(!isDraging())
         {
            return;
         }
         if(param1.target == _dragTarget)
         {
            return;
         }
         param1.stopImmediatePropagation();
         _overTarget = getIDropObject(param1.target as DisplayObject);
         if(_overTarget)
         {
            _overTarget.dragHandler(DragManager.OVER,_dragTarget,_overTarget);
         }
         else if(_defaultOverHandler != null)
         {
            _defaultOverHandler();
         }
      }
      
      private static function getIDropObject(param1:DisplayObject) : IDropable
      {
         if(param1 is IDropable)
         {
            return param1 as IDropable;
         }
         if(param1.parent)
         {
            return getIDropObject(param1.parent);
         }
         return null;
      }
      
      public static function startDrag(param1:DragSprite, param2:Boolean = false, param3:Rectangle = null) : void
      {
         if(isDraging())
         {
            return;
         }
         _dragTarget = param1;
         _overTarget = _dragTarget.sourceSp as IDropable;
         _targetPrimaryMouseEnable = _dragTarget.mouseEnabled;
         _targetPrimaryMouseChildren = _dragTarget.mouseChildren;
         _dragTarget.mouseEnabled = _dragTarget.mouseEnabled = false;
         _dragTarget.startDrag(param2,param3);
         _dragBase.addEventListener(MouseEvent.MOUSE_OVER,dragOverHandler,true);
         _dragBase.addEventListener(MouseEvent.MOUSE_OUT,dragOutHandler,true,1000);
      }
      
      public static function stopDrag() : void
      {
         if(!isDraging())
         {
            return;
         }
         _dragTarget.mouseEnabled = _targetPrimaryMouseEnable;
         _dragTarget.mouseChildren = _targetPrimaryMouseChildren;
         _dragTarget.stopDrag();
         if(_overTarget)
         {
            _overTarget.dragHandler(DragManager.DROP,_dragTarget,_overTarget);
         }
         else
         {
            _dragTarget.sourceSp && _dragTarget.sourceSp.dragOver();
            _dragTarget.dragOver();
            _defaultDropHandler();
         }
         _dragBase.removeEventListener(MouseEvent.MOUSE_OVER,dragOverHandler,true);
         _dragBase.removeEventListener(MouseEvent.MOUSE_OUT,dragOutHandler,true);
         _dragTarget = null;
         _overTarget = null;
      }
   }
}

