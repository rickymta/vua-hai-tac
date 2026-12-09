package choiceness.mvc.mediator
{
   import choiceness.mvc.view.ui.KingPeakItemGain;
   import choiceness.mvc.view.ui.KingPeakMatchMassWin;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class KingPeakMassMediator extends PirateMediator
   {
      
      public static const NAME:String = "choiceness.mvc.mediator.MassMediator";
      
      private var _itemData:Array;
      
      public function KingPeakMassMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this.getView().closeHander = this.close;
      }
      
      private function close() : void
      {
         if(this._itemData)
         {
            while(this._itemData.length)
            {
               this._itemData.pop();
            }
            this._itemData = null;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_KINGPEAK_CHOICENESS_GETSELECTINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         if(param1.getName() == NoticeConst.SC_KINGPEAK_CHOICENESS_GETSELECTINFO)
         {
            this.addData(_loc2_);
         }
      }
      
      private function addData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:KingPeakItemGain = null;
         var _loc10_:Object = null;
         if(this._itemData == null)
         {
            this._itemData = [];
         }
         while(this.getView().sp.numChildren)
         {
            this.getView().sp.removeChildAt(0);
         }
         for(_loc3_ in param1.data)
         {
            _loc8_ = {};
            _loc8_.round = 0;
            _loc8_.isSelect = 1;
            _loc8_.count = _loc3_;
            _loc8_.battle = param1.data[_loc3_];
            this._itemData.unshift(_loc8_);
         }
         _loc4_ = 0;
         _loc5_ = [];
         _loc6_ = 5;
         for each(_loc7_ in this._itemData)
         {
            _loc5_ = [];
            _loc4_ = 0;
            if(_loc7_.round > 0)
            {
               if(_loc7_.battle.length <= 0)
               {
                  return;
               }
               for each(_loc10_ in _loc7_.battle)
               {
                  _loc5_.push(_loc10_);
                  if(_loc10_.myself == _loc10_.winer)
                  {
                     _loc4_++;
                  }
               }
            }
            else
            {
               _loc7_.battle["winer"] = _loc7_.battle["win"];
               _loc5_.push(_loc7_.battle);
               if(_loc7_.battle.myself == _loc7_.battle.winer)
               {
                  _loc4_++;
               }
            }
            _loc9_ = new KingPeakItemGain();
            _loc9_.y = _loc6_;
            _loc6_ = _loc9_.y + _loc9_.height;
            _loc9_.showData(_loc5_.slice(),_loc4_,_loc7_.round,_loc7_.isSelect,_loc7_.count);
            this.getView().sp.addChild(_loc9_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Object = null;
         this._itemData = [];
         while(this.getView().sp.numChildren)
         {
            this.getView().sp.removeChildAt(0);
         }
         var _loc3_:Array = [];
         for(_loc4_ in param1)
         {
            _loc5_ = {};
            _loc5_.round = _loc4_;
            _loc5_.isSelect = 0;
            _loc5_.count = _loc4_;
            _loc5_.battle = param1[_loc4_].battle;
            _loc3_.push(_loc5_);
         }
         this.getView().desc1.visible = true;
         this.getView().desc1.y = 295;
         this.getView().desc1.text = Globalization.getString("matchRule.10");
         this.getView().desc1.x = 90;
         this._itemData = this._itemData.concat(_loc3_.slice());
      }
      
      public function show(param1:Object) : void
      {
         this.setData(param1);
         this.getView().x = 487;
         this.getView().y = 136;
      }
      
      public function getView() : KingPeakMatchMassWin
      {
         return this.viewComponent as KingPeakMatchMassWin;
      }
   }
}

