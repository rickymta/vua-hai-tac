package attackongeneralsfightmodule.mvc.controller
{
   import attackongeneralsfightmodule.mvc.model.DataProxy;
   import attackongeneralsfightmodule.mvc.view.AttackOnGeneralsFightMediator;
   import attackongeneralsfightmodule.mvc.view.components.FightLayerComp;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import mmo.Core;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.TextStyle;
   import util.ViewUtilities;
   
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
         var _loc11_:MovieClip = null;
         var _loc13_:* = 0;
         this._dataProxy.fightVO.roadsNum = this._dataProxy.fightVO.currentLevel.lineNumber;
         this._dataProxy.fightVO.paths = new Dictionary();
         var _loc2_:FightLayerComp = (facade.retrieveMediator(AttackOnGeneralsFightMediator.NAME) as AttackOnGeneralsFightMediator).comp.fightLayer;
         var _loc3_:Point = _loc2_.roleLayer.localToGlobal(new Point(0,0));
         var _loc12_:Number = 0;
         _loc13_ = int(_loc2_.roads.numChildren - 1);
         while(_loc13_ > -1)
         {
            _loc11_ = _loc2_.roads.getChildAt(_loc13_) as MovieClip;
            ViewUtilities.convertButtonMode(_loc11_);
            if(_loc13_ < this._dataProxy.fightVO.roadsNum)
            {
               _loc11_.visible = true;
               _loc12_ += _loc11_.height;
            }
            else
            {
               _loc11_.visible = false;
            }
            _loc13_--;
         }
         _loc2_.roadsAndPortals.y = Core.baseStgH - _loc12_ - 100;
         _loc13_ = int(this._dataProxy.fightVO.roadsNum - 1);
         while(_loc13_ > -1)
         {
            _loc4_ = _loc2_.portalsA.getChildAt(_loc13_).localToGlobal(new Point(0,0));
            _loc5_ = _loc2_.portalsB.getChildAt(_loc13_).localToGlobal(new Point(0,0));
            _loc6_ = new Point(_loc4_.x - _loc3_.x,_loc4_.y - _loc3_.y);
            _loc7_ = new Point(_loc5_.x - _loc3_.x,_loc5_.y - _loc3_.y);
            _loc8_ = Math.abs(_loc7_.x - _loc6_.x);
            _loc9_ = Math.abs(_loc7_.y - _loc6_.y);
            _loc10_ = Math.sqrt(Math.pow(_loc8_,2) + Math.pow(_loc9_,2));
            this._dataProxy.fightVO.paths[TextStyle.CHAR_UNDERLINE + String(_loc13_)] = [_loc6_,_loc7_,_loc10_,_loc8_,_loc9_];
            _loc13_--;
         }
         this._dataProxy.setTransferWalk();
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

