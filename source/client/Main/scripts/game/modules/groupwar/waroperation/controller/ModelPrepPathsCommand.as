package game.modules.groupwar.waroperation.controller
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.view.WarOperationMediator;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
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
         var _loc7_:Point = null;
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:Dictionary = new Dictionary();
         var _loc3_:WarOperationComp = (facade.retrieveMediator(WarOperationMediator.NAME) as WarOperationMediator).comp;
         var _loc4_:MovieClip = _loc3_.portalsA;
         var _loc5_:MovieClip = _loc3_.portalsB;
         this._dataProxy.fightVO.roadsNum = _loc4_.numChildren;
         var _loc6_:Point = _loc3_.roleLayer.localToGlobal(new Point(0,0));
         var _loc14_:* = int(this._dataProxy.fightVO.roadsNum - 1);
         while(_loc14_ > -1)
         {
            _loc7_ = _loc4_.getChildAt(_loc14_).localToGlobal(new Point(0,0));
            _loc8_ = _loc5_.getChildAt(_loc14_).localToGlobal(new Point(0,0));
            _loc9_ = new Point(_loc7_.x - _loc6_.x,_loc7_.y - _loc6_.y);
            _loc10_ = new Point(_loc8_.x - _loc6_.x,_loc8_.y - _loc6_.y);
            _loc11_ = Math.abs(_loc10_.x - _loc9_.x);
            _loc12_ = Math.abs(_loc10_.y - _loc9_.y);
            _loc13_ = Math.sqrt(Math.pow(_loc11_,2) + Math.pow(_loc12_,2));
            _loc2_[TextStyle.CHAR_UNDERLINE + String(_loc14_)] = [_loc9_,_loc10_,_loc13_,_loc11_,_loc12_];
            _loc14_--;
         }
         this._dataProxy.setPaths(_loc2_);
         this._dataProxy.setTransferWalk();
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

