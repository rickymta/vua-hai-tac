package cruise.view.mc.component
{
   import cruise.manager.CruiseManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.button.ImgButton;
   
   public class ChooseItem extends Sprite
   {
      
      private var _arrow:ImgButton;
      
      private var _costItem:CostItem;
      
      private var _nodeId:int;
      
      public function ChooseItem(param1:int, param2:int = 0, param3:Boolean = true)
      {
         super();
         this.initUI(param1,param2,param3);
      }
      
      public function get nodeId() : int
      {
         return this._nodeId;
      }
      
      private function initUI(param1:int, param2:int, param3:Boolean) : void
      {
         this._costItem = new CostItem();
         this._costItem.x = 5;
         var _loc4_:String = this.getArrowSkinName(param1,param2);
         this._arrow = new ImgButton(UIManager.getMultiUISkin(_loc4_));
         this.addChild(this._arrow);
         this._arrow.addEventListener(MouseEvent.CLICK,this.onDirectionClick);
         this.addChild(this._costItem);
         this.updateUI(param1,param2,param3);
      }
      
      public function updateUI(param1:int, param2:int = 0, param3:Boolean = true) : void
      {
         var _loc4_:String = this.getArrowSkinName(param1,param2);
         this._arrow.setSkins(UIManager.getMultiUISkin(_loc4_));
         var _loc5_:int = param1 == 0 ? 0 : CruiseManager.getChooseDirectionGold(this._nodeId);
         this._costItem.updateGoldNum(_loc5_);
         this._costItem.y = param3 ? 109 : 90;
      }
      
      private function getArrowSkinName(param1:int, param2:int) : String
      {
         var nodeXML:XML = null;
         var nextNodeArr:Array = null;
         var nodePositionArr:Array = null;
         var nextPoint:Point = null;
         var diffX:Number = NaN;
         var diffY:Number = NaN;
         var nodeId:int = param1;
         var index:int = param2;
         var uiStr:String = "";
         if(nodeId == 0)
         {
            uiStr = "cruiseDirRandom";
         }
         else
         {
            nodeXML = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
            nextNodeArr = String(nodeXML.@nextId).split("|");
            nodePositionArr = String(nodeXML.@islandPoint).split(",");
            this._nodeId = nextNodeArr[index];
            nextPoint = CruiseManager.getNodePointById(nextNodeArr[index]);
            diffX = nextPoint.x - nodePositionArr[0];
            diffY = nextPoint.y - nodePositionArr[1];
            if(Math.abs(diffX) > Math.abs(diffY))
            {
               uiStr = diffX > 0 ? "cruiseDirRight" : "cruiseDirLeft";
            }
            else
            {
               uiStr = diffY > 0 ? "cruiseDirDown" : "cruiseDirUp";
            }
         }
         return uiStr;
      }
      
      private function onDirectionClick(param1:MouseEvent) : void
      {
         this.setBtn();
         this.dispatchEvent(new Event(CruiseManager.SELECT_DIRECTION));
      }
      
      public function setBtn() : void
      {
         this._arrow.goState(2);
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this._arrow,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_OUT,MouseEvent.CLICK);
      }
      
      public function resetBtn() : void
      {
         this._arrow.goState(0);
         BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this._arrow);
      }
   }
}

