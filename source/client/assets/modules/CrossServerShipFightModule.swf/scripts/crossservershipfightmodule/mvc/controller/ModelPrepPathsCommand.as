package crossservershipfightmodule.mvc.controller
{
   import crossservershipfightmodule.mvc.model.DataProxy;
   import crossservershipfightmodule.mvc.view.CrossServerShipFightMediator;
   import crossservershipfightmodule.mvc.view.components.FightLayerComp;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.TextStyle;
   
   public class ModelPrepPathsCommand extends SimpleCommand implements ICommand
   {
      
      public function ModelPrepPathsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         this._dataProxy.fightVO.paths = new Dictionary();
         var _loc2_:FightLayerComp = (facade.retrieveMediator(CrossServerShipFightMediator.NAME) as CrossServerShipFightMediator).comp.fightLayer;
         var _loc3_:Point = _loc2_.roleLayer.localToGlobal(new Point(0,0));
         this._dataProxy.fightVO.roadsNum = _loc2_.portalsA.numChildren;
         var _loc11_:* = int(this._dataProxy.fightVO.roadsNum - 1);
         while(_loc11_ > -1)
         {
            _loc4_ = _loc2_.portalsA.getChildAt(_loc11_).localToGlobal(new Point(0,0));
            _loc5_ = _loc2_.portalsB.getChildAt(_loc11_).localToGlobal(new Point(0,0));
            _loc6_ = new Point(_loc4_.x - _loc3_.x,_loc4_.y - _loc3_.y);
            _loc7_ = new Point(_loc5_.x - _loc3_.x,_loc5_.y - _loc3_.y);
            _loc8_ = Math.abs(_loc7_.x - _loc6_.x);
            _loc9_ = Math.abs(_loc7_.y - _loc6_.y);
            _loc10_ = Math.sqrt(Math.pow(_loc8_,2) + Math.pow(_loc9_,2));
            this._dataProxy.fightVO.paths[TextStyle.CHAR_UNDERLINE + String(_loc11_)] = [_loc6_,_loc7_,_loc10_,_loc8_,_loc9_];
            _loc11_--;
         }
         this._dataProxy.setTransferWalk();
         this._dataProxy.fightVO.roadState = 1;
         if(this._dataProxy.fightVO.roadsNum == 5)
         {
            this._dataProxy.fightVO.roadState = 2;
         }
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

