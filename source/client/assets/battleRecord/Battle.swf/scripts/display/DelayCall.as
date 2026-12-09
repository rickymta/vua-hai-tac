package display
{
   public class DelayCall implements IRenderAble
   {
      
      private var item:DelayCallItem;
      
      public function DelayCall()
      {
         super();
      }
      
      public function setItem(param1:uint, param2:Function, param3:int = 0) : void
      {
         this.item = new DelayCallItem();
         param1 = 1;
         param1 < 1 && (param1);
         this.item.delayCounter = 0;
         this.item.delayTotal = param1;
         this.item.recallFunction = param2;
         this.item.repeatTime = param3;
      }
      
      public function upDate() : void
      {
         if(this.item)
         {
            if(this.item.delayCounter >= this.item.delayTotal)
            {
               this.item.delayCounter = 0;
               --this.item.repeatTime;
               this.item.recallFunction();
               if(this.item.repeatTime <= 0)
               {
                  this.item.recallFunction = null;
                  this.item = null;
                  RenderManager.instance.removeFromRenderList(this);
               }
            }
            else
            {
               ++this.item.delayCounter;
            }
         }
         else
         {
            RenderManager.instance.removeFromRenderList(this);
         }
      }
   }
}

class DelayCallItem
{
   
   public var delayCounter:int;
   
   public var delayTotal:int;
   
   public var recallFunction:Function;
   
   public var repeatTime:int;
   
   public function DelayCallItem()
   {
      super();
   }
}
