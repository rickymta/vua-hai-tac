package sailBoat.mvc.ui
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.ship.ShipData;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class SailBoatMap extends UISprite
   {
      
      public static const OPEN_ROOM:String = "open_Room";
      
      public static const OPEN_NEW_CABIN:String = "open_newCabin";
      
      public static const OPEN:int = 1;
      
      public static const CANOPEN:int = 2;
      
      public static const CLOSE:int = 3;
      
      public static const OPENING:int = 4;
      
      private var _rooms:Dictionary;
      
      private var _mc:MovieClip;
      
      private var lbArr:Array = [];
      
      public function SailBoatMap()
      {
         super();
      }
      
      public function setBoatRoomUI(param1:MovieClip, param2:Dictionary) : void
      {
         var _loc3_:Room = null;
         var _loc4_:Label = null;
         var _loc5_:Object = null;
         this.clearAllChild(this);
         this._rooms = param2;
         for each(_loc3_ in param2)
         {
            if(param1["room_" + _loc3_.id])
            {
               param1["state_" + _loc3_.id].visible = false;
               param1["open_" + _loc3_.id].visible = false;
               _loc4_ = new Label("",TextFormatLib.white_12px);
               param1.addChild(_loc4_);
               _loc4_.text = "LV." + _loc3_.level + " " + _loc3_.name;
               _loc4_.x = param1["greenArrows_" + _loc3_.id].x + 10;
               _loc4_.y = param1["greenArrows_" + _loc3_.id].y - 10;
               _loc4_.mouseEnabled = false;
               if(_loc3_.level < MainData.getInstance().groupData.roleModle.level)
               {
                  param1["greenArrows_" + _loc3_.id].visible = true;
                  param1["greenArrows_" + _loc3_.id].mouseEnabled = false;
                  param1["greenArrows_" + _loc3_.id].mouseChildren = false;
               }
               else
               {
                  param1["greenArrows_" + _loc3_.id].visible = false;
               }
               _loc5_ = new Object();
               _loc5_.id = _loc3_.id;
               _loc5_.value = _loc4_;
               this.lbArr.push(_loc5_);
            }
         }
         this._mc = addChild(param1) as MovieClip;
      }
      
      public function getRoomOpenMC(param1:int) : DisplayObject
      {
         return this._mc["open_" + param1];
      }
      
      public function setRoomState(param1:int, param2:int) : void
      {
         var _loc4_:Button = null;
         var _loc8_:Label = null;
         var _loc9_:Object = null;
         if(!this._mc)
         {
            return;
         }
         if(!this._mc["state_" + param1])
         {
            return;
         }
         var _loc3_:DisplayObject = this._mc["room_" + param1];
         var _loc5_:ShipData = MainData.getInstance().shipData;
         var _loc6_:Room = _loc5_.getRoomByRoomID(param1);
         var _loc7_:int = 0;
         for(; _loc7_ < this.lbArr.length; _loc7_++)
         {
            if(this.lbArr[_loc7_].id != param1)
            {
               continue;
            }
            this.lbArr[_loc7_].value.text = "LV." + _loc6_.level + " " + _loc6_.name;
            switch(param2)
            {
               case OPEN:
                  if(_loc6_.level < MainData.getInstance().groupData.roleModle.level)
                  {
                     if(MainData.getInstance().roomBuild.isAllFreeze())
                     {
                        this.lbArr[_loc7_].value.visible = false;
                     }
                     else
                     {
                        this.lbArr[_loc7_].value.visible = true;
                     }
                  }
                  else
                  {
                     this.lbArr[_loc7_].value.visible = false;
                  }
                  break;
               case OPENING:
                  this.lbArr[_loc7_].value.visible = true;
                  break;
               case CANOPEN:
                  this.lbArr[_loc7_].value.visible = false;
                  break;
               case CLOSE:
                  this.lbArr[_loc7_].value.visible = false;
            }
         }
         switch(param2)
         {
            case OPEN:
               this._mc["state_" + param1].visible = false;
               this._mc["open_" + param1].visible = false;
               _loc3_.addEventListener(MouseEvent.CLICK,this.enterRoomHandler);
               if(_loc6_.level < MainData.getInstance().groupData.roleModle.level)
               {
                  if(MainData.getInstance().roomBuild.isAllFreeze())
                  {
                     this._mc["greenArrows_" + param1].visible = false;
                     _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.overHandler);
                     _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.outHandler);
                  }
                  else
                  {
                     this._mc["greenArrows_" + param1].visible = true;
                     this._mc["greenArrows_" + param1].mouseEnabled = false;
                     this._mc["greenArrows_" + param1].mouseChildren = false;
                     _loc3_.removeEventListener(MouseEvent.ROLL_OVER,this.overHandler);
                     _loc3_.removeEventListener(MouseEvent.ROLL_OUT,this.outHandler);
                  }
               }
               else
               {
                  this._mc["greenArrows_" + param1].visible = false;
                  _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.overHandler);
                  _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.outHandler);
               }
               break;
            case OPENING:
               this._mc["state_" + param1].visible = true;
               this._mc["open_" + param1].visible = false;
               this._mc["greenArrows_" + param1].visible = true;
               this._mc["greenArrows_" + param1].mouseEnabled = false;
               this._mc["greenArrows_" + param1].mouseChildren = false;
               _loc8_ = new Label("",TextFormatLib.white_12px);
               this._mc.addChild(_loc8_);
               _loc8_.text = "LV." + _loc6_.level + " " + _loc6_.name;
               _loc8_.x = this._mc["greenArrows_" + param1].x + 10;
               _loc8_.y = this._mc["greenArrows_" + param1].y - 10;
               _loc9_ = new Object();
               _loc9_.id = param1;
               _loc9_.value = _loc8_;
               _loc8_.visible = true;
               _loc8_.mouseEnabled = false;
               this.lbArr.push(_loc9_);
               _loc3_.removeEventListener(MouseEvent.ROLL_OVER,this.overHandler);
               _loc3_.removeEventListener(MouseEvent.ROLL_OUT,this.outHandler);
               break;
            case CANOPEN:
               this._mc["state_" + param1].visible = true;
               this._mc["open_" + param1].visible = true;
               this._mc["greenArrows_" + param1].visible = false;
               this._mc["open_" + param1].addEventListener(MouseEvent.CLICK,this.openNewCabinHandler);
               break;
            case CLOSE:
               this._mc["open_" + param1].visible = false;
               this._mc["state_" + param1].visible = true;
               this._mc["greenArrows_" + param1].visible = false;
         }
         _loc3_ = null;
      }
      
      private function openNewCabinHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name.split("_")[1]);
         dispatchEvent(new DataEvent(OPEN_NEW_CABIN,false,false,_loc2_.toString()));
      }
      
      private function enterRoomHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name.split("_")[1]);
         dispatchEvent(new DataEvent(OPEN_ROOM,false,false,_loc2_.toString()));
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         UISprite.toolTip.parent && UISprite.toolTip.parent.removeChild(UISprite.toolTip);
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name.split("_")[1]);
         var _loc3_:Point = this.getToolTipPosition(param1.currentTarget as DisplayObject);
         var _loc4_:Room = Room(this._rooms[_loc2_]);
         if(_loc4_)
         {
            UISprite.toolTip.setText("LV." + _loc4_.level + " " + _loc4_.name);
         }
         else
         {
            if(_loc2_ > RoomsLib.SAILOR_ROOM)
            {
               _loc2_ = int(RoomsLib.SAILOR_ROOM);
            }
            UISprite.toolTip.setText(RoomManager.instance.getRoomTemplate(_loc2_).namespace1::name);
         }
         UISprite.toolTip.x = _loc3_.x;
         UISprite.toolTip.y = _loc3_.y;
         UISprite.stg.addChild(UISprite.toolTip);
      }
      
      private function getToolTipPosition(param1:DisplayObject) : Point
      {
         var _loc2_:Rectangle = param1.getBounds(param1.parent);
         var _loc3_:Point = param1.parent.localToGlobal(new Point(_loc2_.x + _loc2_.width + 2,_loc2_.y + _loc2_.height + 2));
         _loc3_.y -= param1.height;
         _loc3_.x > Core.stgW - UISprite.toolTip.width - 3 && (_loc3_.x = Core.stgW - UISprite.toolTip.width - 3);
         _loc3_.x < 0 && (_loc3_.x = 0);
         _loc3_.y > Core.stgH - UISprite.toolTip.height && (_loc3_.y = _loc3_.y - (param1.height + UISprite.toolTip.height));
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._rooms = null;
         this._mc = null;
         UISprite.toolTip.parent && UISprite.toolTip.parent.removeChild(UISprite.toolTip);
      }
   }
}

namespace namespace1 = "game.rooms.framework.interfaces:IBasicRoomInterface";
