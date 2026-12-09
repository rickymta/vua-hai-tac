package choiceness.mvc.mediator
{
   import choiceness.mvc.view.ui.KingPeakItemSprite;
   import choiceness.mvc.view.ui.KingPeakMySupWin;
   import game.data.PirateMediator;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KingPeakMySupMediator extends PirateMediator
   {
      
      public static const NAME:String = "MySupMediator";
      
      public function KingPeakMySupMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:KingPeakItemSprite = null;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         while(this.getView().sp.numChildren > 0)
         {
            this.getView().sp.removeChildAt(0);
         }
         for(_loc4_ in param1)
         {
            _loc5_ = param1[_loc4_];
            _loc6_ = new KingPeakItemSprite();
            _loc6_.y = 2 + _loc6_.height * _loc2_;
            _loc6_.x = 20;
            _loc6_.setData(_loc5_,_loc4_);
            this.getView().sp.addChild(_loc6_);
            _loc3_.push(_loc4_);
            _loc2_++;
         }
         this.getView().text.text = StringUtil.substitute(Globalization.getString("matchRule.11"),_loc3_.length);
         this.getView().x = 535;
         this.getView().y = 165;
      }
      
      public function getView() : KingPeakMySupWin
      {
         return this.viewComponent as KingPeakMySupWin;
      }
   }
}

